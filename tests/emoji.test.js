const test = require("node:test");
const assert = require("node:assert/strict");
const E = require("../emoji.js");

test("ilustra palabras concretas", () => {
  assert.equal(E.forWord("hola"), "👋");
  assert.equal(E.forWord("Buenos días (formal)"), "🌅");
  assert.equal(E.forWord("la madre"), "👩");
  assert.equal(E.forWord("autobús"), "🚌");
  assert.equal(E.forWord("un café"), "☕");
  assert.equal(E.forWord("el té"), "🍵");
  assert.equal(E.forWord("un teléfono"), "📱");
  assert.equal(E.forWord("el medicamento"), "💊");
  assert.equal(E.forWord("un médico / una médica"), "🧑‍⚕️");
});

test("las frases concretas ganan a las palabras sueltas", () => {
  assert.equal(E.forWord("¿Cuánto cuesta?"), "🏷️");
  assert.equal(E.forWord("dolor de cabeza"), "🤕");
  assert.equal(E.forWord("estación de metro"), "🚇");
});

test("las palabras abstractas usan el emoji de su tema", () => {
  assert.deepEqual(E.lookup("aunque", "b1-opinions"), { emoji: "🗣️", exact: false });
  assert.equal(E.forWord("con", "ja-greetings"), "👋");
  assert.equal(E.forWord("", "en-home"), "🏠");
  assert.equal(E.forWord("xyz"), "💬");
});

test("cada emoji del diccionario tiene su imagen 3D, salvo las banderas", () => {
  const fs = require("node:fs");
  const path = require("node:path");
  const all = new Set([...E.RULES, ...E.THEMES].map(([, emoji]) => emoji).concat("💬"));
  const missing = [...all].filter((emoji) => {
    const file = E.imagePath(emoji);
    return file && !fs.existsSync(path.join(__dirname, "..", file));
  });
  assert.deepEqual(missing, []);
  assert.equal(E.imagePath("🇯🇵"), null);
  assert.equal(E.imagePath("👋"), "./assets/emoji/1f44b.png");
});

test("cada tema tiene su escena y el archivo existe", () => {
  const fs = require("node:fs");
  const path = require("node:path");
  for (const [, name] of E.SCENES) {
    assert.ok(fs.existsSync(path.join(__dirname, "..", "assets", "scenes", `${name}.svg`)), name);
  }
  assert.equal(E.sceneFor("ja-greetings").src, "./assets/scenes/saludos.svg");
  assert.equal(E.sceneFor("lavoro").src, "./assets/scenes/trabajo.svg");
  assert.equal(E.sceneFor("b1-wellbeing"), null);
});
