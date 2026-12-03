// Repères 2027 · génère l'image de partage (Open Graph) à partir de carte.html.
// Usage : node outils/partage/generer.mjs   (Playwright et Chromium requis)
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";

const { chromium } = createRequire(import.meta.url)("playwright");
const ici = dirname(fileURLToPath(import.meta.url));
const navigateur = await chromium.launch();
const page = await navigateur.newPage({ viewport: { width: 1200, height: 630 }, deviceScaleFactor: 1 });
await page.goto("file://" + join(ici, "carte.html"));
await page.evaluate(() => document.fonts.ready);
await page.screenshot({ path: join(ici, "../../public/assets/partage.png"), type: "png" });
await navigateur.close();
console.log("public/assets/partage.png écrit (1200 × 630).");
