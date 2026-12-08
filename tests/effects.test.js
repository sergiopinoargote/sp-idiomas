const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const vm = require("node:vm");

const source = fs.readFileSync(path.join(__dirname, "..", "effects.js"), "utf8");

function fakeElement() {
  return {
    children: [],
    style: { values: {}, setProperty(name, value) { this.values[name] = value; } },
    append(...nodes) { this.children.push(...nodes); },
    replaceChildren(...nodes) { this.children = nodes; },
  };
}

function loadEffects({ reducedMotion = false } = {}) {
  const window = {
    matchMedia: () => ({ matches: reducedMotion }),
    document: { createElement: fakeElement },
  };
  vm.runInNewContext(source, { window });
  return window.Effects;
}

test("lanza confeti y repetirlo no acumula piezas", () => {
  const layer = fakeElement();
  const Effects = loadEffects();
  Effects.confetti(layer, 12);
  Effects.confetti(layer, 12);
  assert.equal(layer.children.length, 12);
  assert.match(layer.children[0].style.values["--x"], /%$/);
});

test("no lanza confeti si se pide menos movimiento", () => {
  const layer = fakeElement();
  loadEffects({ reducedMotion: true }).confetti(layer, 12);
  assert.equal(layer.children.length, 0);
});
