const test = require("node:test");
const assert = require("node:assert/strict");
const S = require("../speech.js");

const v = (name, lang, extra = {}) => ({ name, lang, voiceURI: name, default: false, ...extra });

// Lista real de macOS: las voces de broma aparecen antes que la buena.
const macItalian = [
  v("Eddy (Italiano (Italia))", "it-IT"),
  v("Grandma (Italiano (Italia))", "it-IT"),
  v("Rocko (Italiano (Italia))", "it-IT"),
  v("Alice", "it-IT"),
  v("Samantha", "en-US", { default: true })
];

test("descarta voces de broma y elige la natural", () => {
  assert.equal(S.chooseVoice(macItalian, "it-IT").name, "Alice");
});

test("prefiere voces premium o en la nube", () => {
  const voices = [v("Alice", "it-IT"), v("Federica (Premium)", "it-IT"), v("Google italiano", "it-IT")];
  assert.match(S.chooseVoice(voices, "it-IT").name, /Premium/);
  assert.equal(S.chooseVoice([v("Alice", "it-IT"), v("Google italiano", "it-IT")], "it-IT").name, "Google italiano");
});

test("acepta otra variante regional y usa guiones bajos", () => {
  assert.equal(S.chooseVoice([v("Paulina", "es_MX")], "es-ES").name, "Paulina");
  assert.equal(S.chooseVoice([v("Mónica", "es-ES"), v("Paulina", "es-MX")], "es-ES").name, "Mónica");
});

test("sin voz decente devuelve null", () => {
  assert.equal(S.chooseVoice([v("Eddy (Japonés (Japón))", "ja-JP")], "ja-JP"), null);
  assert.equal(S.chooseVoice([v("Samantha", "en-US")], "ja-JP"), null);
  assert.equal(S.chooseVoice([], "ja-JP"), null);
});

test("limpia el texto que se pronuncia", () => {
  assert.equal(S.cleanSpeechText("Ciao — Hola"), "Ciao");
  assert.equal(S.cleanSpeechText("ciao / salve"), "ciao, salve");
  assert.equal(S.cleanSpeechText("Io ___ italiano."), "Io, italiano.");
  assert.equal(S.cleanSpeechText("  "), "");
});

test("trocea textos largos por oraciones", () => {
  const long = "Frase uno. ".repeat(30).trim();
  const chunks = S.splitForSpeech(long, 60);
  assert.ok(chunks.length > 1);
  assert.ok(chunks.every((c) => c.length <= 60));
  assert.deepEqual(S.splitForSpeech("Ciao!"), ["Ciao!"]);
});

test("espera a que lleguen las voces aunque no haya evento voiceschanged", async () => {
  let calls = 0;
  const synth = { getVoices: () => (++calls < 4 ? [] : [{ name: "Alice", lang: "it-IT" }]) };
  const voices = await S.waitForVoices(synth, { timeout: 2000, interval: 10 });
  assert.equal(voices.length, 1);
});

test("si nunca llegan voces, termina con lista vacía", async () => {
  const synth = { getVoices: () => [] };
  assert.deepEqual(await S.waitForVoices(synth, { timeout: 50, interval: 10 }), []);
});
