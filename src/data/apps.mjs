export const apps = [
  ['artcraft-studio', 'ArtCraft Studio', 'svg'], ['photocraft', 'PhotoCraft'],
  ['vectorcraft', 'VectorCraft'], ['filmcraft', 'FilmCraft'], ['lightcraft', 'LightCraft'],
  ['pdfcraft', 'PdfCraft'], ['effectcraft', 'EffectCraft'], ['anicraft', 'AniCraft'], ['designcraft', 'DesignCraft'],
  ['figcraft', 'FigCraft'], ['texturecraft', 'TextureCraft'], ['materialcraft', 'MaterialCraft'],
  ['stencilcraft', 'StencilCraft'], ['fontcraft', 'FontCraft', 'png'], ['soundcraft', 'SoundCraft'], ['loopcraft', 'LoopCraft'], ['wordcraft', 'WordCraft'], ['deckcraft', 'DeckCraft'],
  ['cadcraft', 'CADCraft'], ['gridcraft', 'GridCraft'], ['craft-anything', 'Craft Anything'], ['boxcraft', 'BoxCraft'],
];

// The home page's app categories, in its order; the sidebar groups the official apps by them.
export const appCategories = [
  ['AI and generative media', ['artcraft-studio']],
  ['Graphics and design', ['photocraft', 'vectorcraft', 'lightcraft', 'designcraft', 'figcraft', 'texturecraft', 'materialcraft', 'stencilcraft', 'fontcraft']],
  ['Video and effects', ['filmcraft', 'effectcraft', 'anicraft']],
  ['Audio', ['soundcraft', 'loopcraft']],
  ['CAD and drafting', ['cadcraft']],
  ['Office', ['wordcraft', 'gridcraft', 'deckcraft', 'pdfcraft']],
  ['Developer tools', ['craft-anything', 'boxcraft']],
];
// An official app without a category would vanish from the sidebar: stop the build instead.
const uncategorized = apps.filter(([slug]) => !appCategories.some(([, slugs]) => slugs.includes(slug)));
if (uncategorized.length) throw new Error(`Add to appCategories in src/data/apps.mjs: ${uncategorized.map(([slug]) => slug).join(', ')}`);

export const thirdPartyApps = [
  ['solidcraft', 'SolidCraft', 'png'], ['mailcraft', 'MailCraft', 'png'], ['notecraft', 'NoteCraft', 'png'],
];

export const allApps = [...apps, ...thirdPartyApps];

// Guides that cover every app. Their pages live in src/content/docs/apps/<slug>/ like an app's, so the
// sidebar, the editor and its commit rules treat them the same way.
export const sharedGuides = [['connect-ai', 'Connect an AI assistant', 'svg']];
// The pages every app has, in sidebar order. The sidebar uses this order for a page that has no
// sidebar.order of its own (src/lib/appSidebar.mjs).
export const guides = [
  ['overview', 'Overview'], ['getting-started', 'Getting started'],
  ['install-update', 'Install and update'], ['workflows', 'Workflows'],
  ['troubleshooting', 'Troubleshooting'],
];
