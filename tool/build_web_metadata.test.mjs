import assert from 'node:assert/strict';
import { mkdir, mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { test } from 'node:test';
import { buildWebMetadata } from './build_web_metadata.mjs';

const source = new URL('../web/index.html', import.meta.url);
const nav = new URL('../lib/nav.dart', import.meta.url);
const production = {
  context: 'production',
  siteUrl: 'https://www.curavault.io',
};

async function build(t, environment) {
  const output = await mkdtemp(join(tmpdir(), 'curavault-metadata-'));
  t.after(() => rm(output, { recursive: true, force: true }));
  await writeFile(join(output, 'index.html'), await readFile(source));
  await writeFile(join(output, 'flutter_service_worker.js'), 'legacy worker');
  await mkdir(join(output, 'assets', 'assets', 'fonts'), { recursive: true });
  await writeFile(join(output, 'assets', 'FontManifest.json'), JSON.stringify([
    { family: 'MaterialIcons', fonts: [{ asset: 'fonts/MaterialIcons-Regular.otf' }] },
    { family: 'Roboto', fonts: [{ asset: 'assets/fonts/Roboto.ttf' }] },
    { family: 'Fraunces', fonts: [{ asset: 'assets/fonts/Fraunces.ttf' }] },
  ]));
  await buildWebMetadata(output, environment);
  return (...path) => readFile(join(output, ...path), 'utf8');
}

test('the web bundle selects self-hosted WOFF2 fonts and retains icon mappings', async (t) => {
  const read = await build(t, production);
  const fonts = JSON.parse(await read('assets', 'FontManifest.json'));
  assert.deepEqual(fonts, [
    { family: 'MaterialIcons', fonts: [{ asset: 'fonts/MaterialIcons-Regular.otf' }] },
    { family: 'Roboto', fonts: [{ asset: 'assets/fonts/Roboto-website.woff2' }] },
    { family: 'Fraunces', fonts: [{ asset: 'assets/fonts/Fraunces.woff2' }] },
  ]);
  for (const family of fonts.slice(1)) {
    assert.ok((await read('assets', family.fonts[0].asset)).startsWith('wOF2'));
    assert.match(await read('assets', 'assets', 'fonts', `OFL-${family.family}.txt`),
      /SIL Open Font License/);
  }
});

test('all Flutter routes receive static entry pages with a single title', async (t) => {
  const read = await build(t, production);
  const routes = [...(await readFile(nav, 'utf8')).matchAll(
    /static const String \w+ = '(\/[^']*)';/g)];
  assert.ok(routes.length > 0);
  const titles = [];
  for (const [, route] of routes) {
    const page = await read(route.slice(1), 'index.html');
    const entries = [...page.matchAll(/<title>(.+)<\/title>/g)];
    assert.equal(entries.length, 1, route);
    assert.match(page, /flutter_bootstrap\.js/);
    titles.push(entries[0][1]);
  }
  assert.equal(new Set(titles).size, routes.length);
  await assert.rejects(read('does-not-exist', 'index.html'), { code: 'ENOENT' });
  assert.match(await readFile(new URL('../web/404.html', import.meta.url), 'utf8'),
    /<meta name="robots" content="noindex, nofollow">[\s\S]*Page not found/);
});

test('production indexes marketing pages and protects unindexed routes', async (t) => {
  const read = await build(t, production);
  assert.match(await read('pricing', 'index.html'),
    /rel="canonical" href="https:\/\/www\.curavault\.io\/pricing\/"/);
  assert.match(await read('about', 'index.html'), /property="og:image"[^>]+hero-1200\.webp/);
  const family = await read('for-families', 'index.html');
  assert.match(family, /property="og:locale" content="en_IE"/);
  assert.match(family, /property="og:image:width" content="1200"/);
  assert.match(family, /property="og:image:height" content="800"/);
  assert.doesNotMatch(await read('login', 'index.html'), /property="og:/);
  const sitemap = await read('sitemap.xml');
  const publicDirectories = ['', 'about', 'for-families', 'features',
    'how-it-works', 'pricing', 'security', 'faq'];
  assert.deepEqual([...sitemap.matchAll(/<loc>(.*?)<\/loc>/g)].map(([, url]) => url),
    publicDirectories.map(directory => new URL(directory ? `/${directory}/` : '/',
      production.siteUrl).href));
  for (const directory of publicDirectories) {
    const url = new URL(directory ? `/${directory}/` : '/', production.siteUrl).href;
    const page = await read(directory, 'index.html');
    assert.ok(page.includes(`rel="canonical" href="${url}"`), directory);
    assert.ok(page.includes(`property="og:url" content="${url}"`), directory);
  }
  assert.doesNotMatch(sitemap, /privacy|support|contact|delete-account|terms|data-request|reset-password|login|billing/);
  const headers = await read('_headers');
  assert.match(headers,
    /\/reset-password\n  X-Robots-Tag: noindex, nofollow\n  Cache-Control: no-store\n  Referrer-Policy: no-referrer/);
  assert.match(await read('billing', 'success', 'index.html'), /content="noindex, nofollow"/);
  const privacy = await read('privacy', 'index.html');
  assert.match(privacy, /<title>Website Privacy Notice \| CuraVault<\/title>/);
  assert.match(privacy, /content="noindex, nofollow"/);
  assert.match(await read('terms', 'index.html'),
    /<title>Website Terms of Use \| CuraVault<\/title>/);
  assert.match(await read('robots.txt'), /Sitemap: https:\/\/www\.curavault\.io\/sitemap\.xml/);
});

test('previews and unexpected production domains have no indexable pages', async (t) => {
  for (const environment of [
    { ...production, context: 'deploy-preview' },
    { ...production, siteUrl: 'https://example.netlify.app' },
    {},
  ]) {
    const read = await build(t, environment);
    const home = await read('index.html');
    assert.match(home, /content="noindex, nofollow"/);
    assert.doesNotMatch(home, /rel="canonical"|property="og:/);
    assert.match(await read('_headers'), /^\/\*\n  X-Robots-Tag: noindex, nofollow/);
    assert.doesNotMatch(await read('sitemap.xml'), /<loc>/);
    assert.doesNotMatch(await read('robots.txt'), /Sitemap/);
  }
});

test('new legal routes stay out of public discovery in production context', async (t) => {
  const read = await build(t, production);
  const sitemap = await read('sitemap.xml');
  const headers = await read('_headers');
  for (const route of ['company', 'cookies', 'medical-disclaimer']) {
    const page = await read(route, 'index.html');
    assert.match(page, /content="noindex, nofollow"/);
    assert.doesNotMatch(page, /rel="canonical"|property="og:|H91 C98C|Tooreen/);
    assert.ok(!sitemap.includes(`/${route}</loc>`), route);
    for (const suffix of ['', '/', '/index.html']) {
      assert.ok(headers.includes(`/${route}${suffix}\n  X-Robots-Tag: noindex, nofollow`),
        `/${route}${suffix}`);
    }
  }
});

test('the legacy Flutter worker URL serves an uncached retirement script', async (t) => {
  const read = await build(t, production);
  const worker = await read('flutter_service_worker.js');
  assert.match(worker, /self\.skipWaiting\(\)/);
  assert.match(worker, /self\.registration\.unregister\(\)/);
  assert.doesNotMatch(worker, /legacy worker|client\.navigate|addEventListener\('fetch'/);
  assert.match(await read('_headers'), /\/flutter_service_worker\.js\n  Cache-Control: no-cache/);
});

test('Netlify rewrites only the password recovery entry and protects its target', async (t) => {
  for (const context of ['production', 'deploy-preview']) {
    const read = await build(t, { ...production, context });
    assert.equal(await read('_redirects'),
      '/reset-password  /reset-password/index.html  200!\n');
    assert.match(await read('reset-password', 'index.html'),
      /<meta name="robots" content="noindex, nofollow">/);
    const headers = await read('_headers');
    for (const suffix of ['', '/', '/index.html']) {
      assert.ok(headers.includes(
        `/reset-password${suffix}\n  X-Robots-Tag: noindex, nofollow\n  Cache-Control: no-store\n  Referrer-Policy: no-referrer`,
      ));
    }
  }
});
