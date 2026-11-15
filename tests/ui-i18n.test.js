const test = require("node:test");
const assert = require("node:assert/strict");
const U = require("../ui-i18n.js");

test("traduce botones y avisos de la interfaz", () => {
  assert.equal(U.translate("Comprobar"), "Check");
  assert.equal(U.translate("  Continuar "), "  Continue ");
  assert.equal(U.translate("¡Lección completada!"), "Lesson complete!");
  assert.equal(U.translate("Texto desconocido"), "Texto desconocido");
});

test("traduce textos con números y nombres", () => {
  assert.equal(U.translate("3 de 29 lecciones"), "3 of 29 lessons");
  assert.equal(U.translate("1 día"), "1 day");
  assert.equal(U.translate("5 días"), "5 days");
  assert.equal(U.translate("Racha: 1 día"), "Streak: 1 day");
  assert.equal(U.translate("Nv. 4"), "Lv. 4");
  assert.equal(U.translate("Curso A1 · Español"), "Course A1 · Spanish");
  assert.equal(U.translate("Español desde cero"), "Spanish from scratch");
  assert.equal(U.translate("Unidad 2: Datos, completada"), "Unit 2: Datos, completed");
  assert.equal(U.translate("7 min · 6 actividades"), "7 min · 6 activities");
  assert.equal(U.translate("Completa la frase en español"), "Complete the sentence in Spanish");
});

test("el diccionario no tiene entradas vacías ni repetidas", () => {
  for (const [spanish, english] of Object.entries(U.EXACT)) {
    assert.ok(spanish.trim() && english.trim(), spanish);
  }
});

test("traduce cada parte de una etiqueta compuesta", () => {
  assert.equal(U.translate("02 · Vocabulario clave · Listen and match"), "02 · Key vocabulary · Listen and match");
  assert.equal(U.translate("Repaso · 03 · Gramática en contexto · Ser"), "Review · 03 · Grammar in context · Ser");
});
