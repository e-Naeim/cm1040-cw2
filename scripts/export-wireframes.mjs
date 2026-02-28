/**
 * Export Wireframes to High-Quality Images
 *
 * Usage:
 *   1. npm install puppeteer   (one-time setup, run from project root)
 *   2. node scripts/export-wireframes.mjs
 *
 * Output: wireframes/ folder with PNG images for every page + viewport combo
 */

import puppeteer from "puppeteer";
import { fileURLToPath } from "url";
import path from "path";
import fs from "fs";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const projectRoot = path.resolve(__dirname, "..");
const wireframeHTML = path.join(projectRoot, "wireframe-generator.html");
const outputDir = path.join(projectRoot, "wireframes");

// All page/viewport combinations
const pages = [
  { page: "index", label: "home" },
  { page: "era1", label: "dial-up-era" },
  { page: "era2", label: "broadband-era" },
  { page: "era3", label: "mobile-digital" },
  { page: "about", label: "about" },
];

const viewports = [
  { vp: "desktop", width: 1280, label: "desktop" },
  { vp: "mobile", width: 375, label: "mobile" },
];

// Device scale factor for high-quality output (2x = retina)
const DEVICE_SCALE_FACTOR = 2;

async function main() {
  // Ensure output directory exists
  if (!fs.existsSync(outputDir)) {
    fs.mkdirSync(outputDir, { recursive: true });
  }

  console.log("Launching browser...");
  const browser = await puppeteer.launch({
    headless: true,
    args: ["--no-sandbox", "--disable-setuid-sandbox"],
  });

  const tab = await browser.newPage();

  for (const vp of viewports) {
    for (const pg of pages) {
      const url = `file:///${wireframeHTML.replace(/\\/g, "/")}?page=${pg.page}&vp=${vp.vp}`;
      const filename = `${pg.label}-${vp.label}.png`;
      const filepath = path.join(outputDir, filename);

      // Set viewport to match the wireframe width; height will auto-expand
      await tab.setViewport({
        width: vp.width,
        height: 800,
        deviceScaleFactor: DEVICE_SCALE_FACTOR,
      });

      console.log(`  Rendering ${pg.label} (${vp.label})...`);
      await tab.goto(url, { waitUntil: "networkidle0", timeout: 30000 });

      // Wait a tick for any JS rendering to complete
      await tab.evaluate(() => new Promise((r) => setTimeout(r, 300)));

      // Screenshot only the .canvas element (the wireframe itself, no surrounding whitespace)
      const canvasEl = await tab.$("#canvas");
      if (!canvasEl) {
        console.warn(`    WARNING: #canvas not found for ${pg.label}-${vp.label}, skipping.`);
        continue;
      }

      await canvasEl.screenshot({
        path: filepath,
        type: "png",
        omitBackground: false,
      });

      // Report file size
      const stats = fs.statSync(filepath);
      const sizeKB = (stats.size / 1024).toFixed(0);
      console.log(`    Saved ${filename} (${sizeKB} KB)`);
    }
  }

  await browser.close();
  console.log(`\nDone! ${pages.length * viewports.length} wireframes exported to: wireframes/`);
}

main().catch((err) => {
  console.error("Error:", err.message);
  process.exit(1);
});
