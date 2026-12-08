const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const Parallax = require("../parallax.js");

const root = path.join(__dirname, "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");

function fakeGsap({ reducedMotion = false } = {}) {
  const calls = { plugins: [], tweens: [] };
  return {
    calls,
    registerPlugin: (plugin) => calls.plugins.push(plugin),
    matchMedia: () => ({
      add: (query, setup) => {
        assert.equal(query, "(prefers-reduced-motion: no-preference)");
        if (!reducedMotion) setup();
      },
    }),
    fromTo: (target, from, to) => calls.tweens.push({ target, from, to }),
  };
}

function fakeSection(count) {
  const cards = Array.from({ length: count }, (_, id) => ({ id, querySelector: () => ({ image: id }) }));
  return { querySelectorAll: () => cards };
}

test("cada tarjeta se expande ligada al scroll y su imagen se desplaza aparte", () => {
  const gsap = fakeGsap();
  const plugin = {};
  Parallax.init({ gsap, ScrollTrigger: plugin, section: fakeSection(2) });
  assert.deepEqual(gsap.calls.plugins, [plugin]);
  assert.equal(gsap.calls.tweens.length, 4);
  const [card, image] = gsap.calls.tweens;
  assert.ok(card.from.scale < card.to.scale);
  assert.ok(card.to.scrollTrigger.scrub > 0);
  assert.notEqual(image.from.yPercent, image.to.yPercent);
});

test("no anima nada si se pide menos movimiento", () => {
  const gsap = fakeGsap({ reducedMotion: true });
  Parallax.init({ gsap, ScrollTrigger: {}, section: fakeSection(2) });
  assert.equal(gsap.calls.tweens.length, 0);
});

test("sin GSAP o sin galería la app sigue funcionando", () => {
  assert.doesNotThrow(() => Parallax.init({ gsap: undefined, ScrollTrigger: undefined, section: fakeSection(1) }));
  assert.doesNotThrow(() => Parallax.init({ gsap: fakeGsap(), ScrollTrigger: {}, section: null }));
});

test("la galería se carga, se guarda sin conexión y se publica", () => {
  const html = read("index.html");
  const worker = read("sw.js");
  const build = read("scripts/build-public.sh");
  for (const file of ["vendor/gsap.min.js", "vendor/ScrollTrigger.min.js", "parallax.js"]) {
    assert.ok(html.includes(`src="./${file}"`), file);
    assert.ok(worker.includes(`"./${file}"`), file);
    assert.ok(build.includes(file), file);
  }
  assert.equal((html.match(/class="showcase-card"/g) || []).length, 8);
});
