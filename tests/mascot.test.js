const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const Mascot = require("../mascot.js");

const root = path.join(__dirname, "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");

test("reacciona según el resultado de la respuesta", () => {
  assert.equal(Mascot.moodFor({ correct: true, combo: 1 }), "happy");
  assert.equal(Mascot.moodFor({ correct: false, combo: 0 }), "retry");
});

test("celebra a partir de tres aciertos seguidos", () => {
  assert.equal(Mascot.moodFor({ correct: true, combo: 2 }), "happy");
  assert.equal(Mascot.moodFor({ correct: true, combo: 3 }), "party");
});

test("cambia la imagen del personaje y trata un ánimo desconocido como reposo", () => {
  const image = { setAttribute(name, value) { this[name] = value; } };
  Mascot.show(image, "retry");
  assert.equal(image.src, "./assets/mascot/retry.svg");
  Mascot.show(image, "enfadado");
  assert.equal(image.src, "./assets/mascot/idle.svg");
  assert.doesNotThrow(() => Mascot.show(null, "happy"));
});

test("cada ánimo tiene su SVG, respeta menos movimiento y funciona sin conexión", () => {
  const worker = read("sw.js");
  assert.ok(worker.includes('"./mascot.js"'));
  for (const mood of Mascot.MOODS) {
    const svg = read(`assets/mascot/${mood}.svg`);
    assert.ok(svg.includes("prefers-reduced-motion"), mood);
    assert.ok(worker.includes(`"./assets/mascot/${mood}.svg"`), mood);
  }
});

test("la carpeta publicable incluye al personaje", () => {
  const build = read("scripts/build-public.sh");
  assert.match(build, /mascot\.js/);
  assert.match(build, /assets\/mascot/);
});

test("tras un fallo vuelve a la espera al elegir otra vez, pero no interrumpe una celebración", () => {
  const image = {
    setAttribute(name, value) { this[name] = value; },
    getAttribute(name) { return this[name]; },
  };
  Mascot.show(image, "retry");
  Mascot.rest(image);
  assert.equal(image.src, "./assets/mascot/idle.svg");
  Mascot.show(image, "happy");
  Mascot.rest(image);
  assert.equal(image.src, "./assets/mascot/happy.svg");
  assert.doesNotThrow(() => Mascot.rest(null));
});

test("la pantalla final muestra el trofeo", () => {
  assert.ok(Mascot.MOODS.includes("trophy"));
  assert.match(read("index.html"), /complete-hero[\s\S]{0,120}assets\/mascot\/trophy\.svg/);
});
