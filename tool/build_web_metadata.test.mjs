import assert from 'node:assert/strict';
import { mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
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
  await buildWebMetadata(output, environment);
  return (...path) => readFile(join(output, ...path), 'utf8');
}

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

test('production indexes marketing pages and protects private and draft routes', async (t) => {
  const read = await build(t, production);
  assert.match(await read('pricing', 'index.html'),
    /rel="canonical" href="https:\/\/www\.curavault\.io\/pricing"/);
  assert.match(await read('about', 'index.html'), /property="og:image"[^>]+hero-1200\.webp/);
  const family = await read('for-families', 'index.html');
  assert.match(family, /property="og:locale" content="en_IE"/);
  assert.match(family, /property="og:image:width" content="1200"/);
  assert.match(family, /property="og:image:height" content="800"/);
  assert.doesNotMatch(await read('login', 'index.html'), /property="og:/);
  const sitemap = await read('sitemap.xml');
  assert.match(sitemap, /www\.curavault\.io\/pricing/);
  assert.doesNotMatch(sitemap, /privacy|support|contact|delete-account|terms|data-request|reset-password|login|billing/);
  const headers = await read('_headers');
  assert.match(headers,
    /\/reset-password\n  X-Robots-Tag: noindex, nofollow\n  Cache-Control: no-store\n  Referrer-Policy: no-referrer/);
  assert.match(await read('billing', 'success', 'index.html'), /content="noindex, nofollow"/);
  assert.match(await read('privacy', 'index.html'), /content="noindex, nofollow"/);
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

test('the legacy Flutter worker URL serves an uncached retirement script', async (t) => {
  const read = await build(t, production);
  const worker = await read('flutter_service_worker.js');
  assert.match(worker, /self\.skipWaiting\(\)/);
  assert.match(worker, /self\.registration\.unregister\(\)/);
  assert.doesNotMatch(worker, /legacy worker|client\.navigate|addEventListener\('fetch'/);
  assert.match(await read('_headers'), /\/flutter_service_worker\.js\n  Cache-Control: no-cache/);
});
