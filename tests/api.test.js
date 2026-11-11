const test = require("node:test");
const assert = require("node:assert/strict");
const Api = require("../api.js");

test("identificador remoto", () => {
  assert.equal(
    Api.remoteLessonId({ language: "it", level: "A1" }, "saludos", "saludos-1"),
    "course-it-es-a1-saludos-saludos-1"
  );
  assert.equal(
    Api.remoteLessonId({ language: "pt", level: "C2" }, "c2-unit-7", "x"),
    "course-pt-es-c2-c2-unit-7-x"
  );
});

test("los identificadores remotos coinciden con los del contenido exportado", () => {
  const normalized = require("../database/content.normalized.json");
  const ids = new Set(normalized.lessons.map((lesson) => lesson.id));
  globalThis.window = globalThis;
  require("../curriculum-a1-it.js");
  const course = globalThis.window.ITALIAN_A1_CURRICULUM;
  const local = course.units.flatMap((unit) =>
    unit.lessons.map((lesson) => Api.remoteLessonId(course.metadata, unit.id, lesson.id)));
  assert.ok(local.length > 0);
  assert.deepEqual(local.filter((id) => !ids.has(id)), []);
});

test("códigos y mensajes de error", () => {
  assert.equal(Api.errorCode({ message: "invalid_lesson" }), "invalid_lesson");
  assert.equal(Api.errorCode({ message: "not_authenticated" }), "not_authenticated");
  assert.equal(Api.errorCode({ message: 'relation "profiles" does not exist' }), "generic");
  assert.equal(Api.errorCode(new TypeError("Failed to fetch")), "network");
  assert.equal(Api.errorCode({ message: "TypeError: Load failed" }), "network");
  assert.equal(Api.errorCode({ message: "JWT expired", code: "PGRST301" }), "not_authenticated");
  assert.equal(Api.errorCode(null), "generic");
  assert.equal(Api.userMessage("generic"), "Algo salió mal. Inténtalo de nuevo.");
  assert.equal(Api.userMessage("codigo-desconocido"), "Algo salió mal. Inténtalo de nuevo.");
  assert.equal(Api.userMessage('relation "profiles" does not exist'), "Algo salió mal. Inténtalo de nuevo.");
  assert.notEqual(Api.userMessage("network"), Api.userMessage("generic"));
});

test("validación de entradas", () => {
  assert.deepEqual(["a@b.co", "a@b", "", " a@b.co", "a b@c.co"].map(Api.isValidEmail),
    [true, false, false, false, false]);
  assert.equal(Api.isValidEmail(`${"a".repeat(250)}@b.co`), false);
  assert.deepEqual(["Ana", "A", "x".repeat(31), "<b>hola</b>", "José_2", 42].map(Api.isValidDisplayName),
    [true, false, false, false, true, false]);
});

test("la cola no duplica, conserva lo pendiente si falla la red y descarta lecciones inválidas", async () => {
  let stored = [];
  const sent = [];
  let failAt = "b";
  const queue = Api.createSyncQueue({
    load: () => stored,
    save: (items) => { stored = items; },
    send: async (item) => {
      if (item.id === failAt) throw new Error("network");
      if (item.id === "bad") throw new Error("invalid_lesson");
      sent.push(item.id);
    }
  });
  ["a", "a", "bad", "b", "c"].forEach((id) => queue.enqueue({ id, mistakes: 0 }));
  assert.equal(stored.length, 4);
  assert.deepEqual(await queue.flush(), { sent: 1, remaining: 2 });
  assert.deepEqual(stored.map((item) => item.id), ["b", "c"]);
  failAt = "";
  assert.deepEqual(await queue.flush(), { sent: 2, remaining: 0 });
  assert.deepEqual(sent, ["a", "b", "c"]);
});

test("dos vaciados simultáneos de la cola no envían dos veces", async () => {
  let stored = [{ id: "a", mistakes: 0 }, { id: "b", mistakes: 0 }];
  const sent = [];
  const queue = Api.createSyncQueue({
    load: () => stored,
    save: (items) => { stored = items; },
    send: async (item) => {
      await new Promise((resolve) => setTimeout(resolve, 5));
      sent.push(item.id);
    }
  });
  await Promise.all([queue.flush(), queue.flush()]);
  assert.deepEqual(sent, ["a", "b"]);
  assert.deepEqual(stored, []);
});

test("sin configuración la API queda desactivada", () => {
  assert.equal(Api.isEnabled(), false);
});

test("solo se reenvían las lecciones locales que el servidor no tiene", () => {
  const local = [{ id: "a", mistakes: 1 }, { id: "b", mistakes: 1 }, { id: "c", mistakes: 1 }];
  assert.deepEqual(Api.missingCompletions(local, ["b", "z"]), [{ id: "a", mistakes: 1 }, { id: "c", mistakes: 1 }]);
  assert.deepEqual(Api.missingCompletions(local, ["a", "b", "c"]), []);
  assert.deepEqual(Api.missingCompletions([], ["a"]), []);
});

test("el progreso del dispositivo solo se sube a la cuenta que lo generó", () => {
  assert.equal(Api.deviceProgressAction(null, "u-1"), "adopt");     // invitado que crea su cuenta
  assert.equal(Api.deviceProgressAction("u-1", "u-1"), "keep");     // la misma persona vuelve a entrar
  assert.equal(Api.deviceProgressAction("u-1", "u-2"), "replace");  // otra cuenta en el mismo dispositivo
});
