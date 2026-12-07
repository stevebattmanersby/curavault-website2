import { copyFile, mkdir, readFile, writeFile } from 'node:fs/promises';
import { join } from 'node:path';
import { pathToFileURL } from 'node:url';

const origin = 'https://www.curavault.io';
const publicRoutes = {
  '/': ['Personal health records | CuraVault', 'A simpler way to organise your health information, feel prepared and support the people you care about.'],
  '/about': ['About | CuraVault', 'Meet CuraVault, a simpler way to gather the personal and family health records you use.'],
  '/for-families': ['For families | CuraVault', 'Organise health documents by person and help the people you care for prepare for appointments.'],
  '/features': ['Features | CuraVault', 'Explore how CuraVault helps you organise documents and personal health records.'],
  '/how-it-works': ['How it works | CuraVault', 'Explore how CuraVault is designed to organise personal health records.'],
  '/pricing': ['Pricing | CuraVault', 'Compare CuraVault’s planned Starter, Plus and Family pricing, account allowances, optional boosts and cardless trial.'],
  '/security': ['Security and privacy | CuraVault', 'Find website privacy information and the status of product disclosures.'],
  '/faq': ['Frequently asked questions | CuraVault', 'Find answers to common questions about CuraVault.'],
};
const unindexedRoutes = {
  '/company': 'Company information',
  '/cookies': 'Cookie and Browser Storage Notice',
  '/medical-disclaimer': 'Medical Information Disclaimer',
  '/support': 'Support',
  '/contact': 'Contact',
  '/privacy': 'Website Privacy Notice',
  '/delete-account': 'Account deletion',
  '/terms': 'Website Terms of Use',
  '/data-request': 'Privacy requests',
};
const privateRoutes = {
  '/billing/success': 'Checkout return',
  '/billing/cancel': 'Checkout interrupted',
  '/reset-password': 'Reset password',
  '/login': 'Web account access',
};

const metadataPattern =
  /<!-- CURAVAULT_METADATA_START -->[\s\S]*?<!-- CURAVAULT_METADATA_END -->/;
const webFonts = new Map([
  ['Roboto', ['Roboto.ttf', 'Roboto-website.woff2']],
  ['Fraunces', ['Fraunces.ttf', 'Fraunces.woff2']],
]);
// Directory index pages are served at the trailing-slash URL in production.
const canonicalUrl = (route) => new URL(route === '/' ? route : `${route}/`, origin).href;
const escapeHtml = (value) => value
  .replaceAll('&', '&amp;')
  .replaceAll('<', '&lt;')
  .replaceAll('>', '&gt;')
  .replaceAll('"', '&quot;');

async function prepareWebFonts(output) {
  const manifestPath = join(output, 'assets', 'FontManifest.json');
  const manifest = JSON.parse(await readFile(manifestPath, 'utf8'));
  for (const [family, [original, compressed]] of webFonts) {
    const originalPath = `assets/fonts/${original}`;
    const compressedPath = `assets/fonts/${compressed}`;
    const font = manifest.find(entry => entry.family === family)?.fonts.find(
      face => [originalPath, compressedPath].includes(face.asset));
    if (!font) throw new Error(`Missing ${family} in the Flutter font manifest.`);
    await copyFile(new URL(`../assets/fonts/${compressed}`, import.meta.url),
      join(output, 'assets', compressedPath));
    const license = `assets/fonts/OFL-${family}.txt`;
    await copyFile(new URL(`../${license}`, import.meta.url), join(output, 'assets', license));
    font.asset = compressedPath;
  }
  await writeFile(manifestPath, JSON.stringify(manifest));
}

export async function buildWebMetadata(output, { context, siteUrl } = {}) {
  const indexable = context === 'production' &&
    siteUrl?.replace(/\/$/, '') === origin;
  const indexPath = join(output, 'index.html');
  const template = await readFile(indexPath, 'utf8');
  if (!metadataPattern.test(template)) {
    throw new Error('Flutter index.html is missing the CuraVault metadata markers.');
  }
  await prepareWebFonts(output);
  const routes = {
    ...publicRoutes,
    ...Object.fromEntries(
      Object.entries({ ...unindexedRoutes, ...privateRoutes }).map(([route, label]) =>
        [route, [`${label} | CuraVault`, `${label} information for CuraVault.`]]),
    ),
  };
  for (const [route, [title, description]] of Object.entries(routes)) {
    const publicPage = Object.hasOwn(publicRoutes, route);
    const metadata = [
      '<!-- CURAVAULT_METADATA_START -->',
      `<title>${escapeHtml(title)}</title>`,
      `<meta name="description" content="${escapeHtml(description)}">`,
      ...(publicPage && indexable ? [
        '<meta property="og:type" content="website">',
        '<meta property="og:site_name" content="CuraVault">',
        '<meta property="og:locale" content="en_IE">',
        `<meta property="og:title" content="${escapeHtml(title)}">`,
        `<meta property="og:description" content="${escapeHtml(description)}">`,
        `<meta property="og:url" content="${canonicalUrl(route)}">`,
        `<meta property="og:image" content="${origin}/assets/assets/marketing/hero-1200.webp">`,
        '<meta property="og:image:type" content="image/webp">',
        '<meta property="og:image:width" content="1200">',
        '<meta property="og:image:height" content="800">',
        '<meta property="og:image:alt" content="A mother and daughter laughing together at their kitchen table">',
        '<meta name="twitter:card" content="summary_large_image">',
      ] : []),
      publicPage && indexable
        ? `<link rel="canonical" href="${canonicalUrl(route)}">`
        : '<meta name="robots" content="noindex, nofollow">',
      '<!-- CURAVAULT_METADATA_END -->',
    ];
    const directory = join(output, route.slice(1));
    await mkdir(directory, { recursive: true });
    await writeFile(join(directory, 'index.html'),
      template.replace(metadataPattern, metadata.join('\n  ')));
  }

  const noindexHeaders = indexable ? [] : ['/*\n  X-Robots-Tag: noindex, nofollow'];
  for (const route of [...Object.keys(unindexedRoutes), ...Object.keys(privateRoutes)]) {
    const fields = ['  X-Robots-Tag: noindex, nofollow'];
    if (Object.hasOwn(privateRoutes, route)) {
      fields.push('  Cache-Control: no-store', '  Referrer-Policy: no-referrer');
    }
    for (const path of [route, `${route}/`, `${route}/index.html`]) {
      noindexHeaders.push([path, ...fields].join('\n'));
    }
  }
  const retirementWorker = await readFile(new URL('./retire_flutter_service_worker.js', import.meta.url));
  await writeFile(join(output, 'flutter_service_worker.js'), retirementWorker);
  noindexHeaders.push('/flutter_service_worker.js\n  Cache-Control: no-cache');
  noindexHeaders.push('/404.html\n  X-Robots-Tag: noindex, nofollow');
  await writeFile(join(output, '_headers'), `${noindexHeaders.join('\n\n')}\n`);

  // Serve recovery directly so a URL containing a credential needs no slash redirect.
  await writeFile(join(output, '_redirects'),
    '/reset-password  /reset-password/index.html  200!\n');

  const sitemapEntries = indexable ? Object.keys(publicRoutes).map(
    (route) => `  <url><loc>${canonicalUrl(route)}</loc></url>`) : [];
  await writeFile(join(output, 'sitemap.xml'), [
    '<?xml version="1.0" encoding="UTF-8"?>',
    '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    ...sitemapEntries,
    '</urlset>',
    '',
  ].join('\n'));
  await writeFile(join(output, 'robots.txt'), indexable
    ? `User-agent: *\nAllow: /\nSitemap: ${origin}/sitemap.xml\n`
    : 'User-agent: *\nAllow: /\n');
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  if (!process.argv[2]) throw new Error('Provide the Flutter web output directory.');
  await buildWebMetadata(process.argv[2], {
    context: process.env.CONTEXT,
    siteUrl: process.env.URL,
  });
}
