const test = require("node:test");
const assert = require("node:assert/strict");
const { sqlLiteral, buildSeedFiles } = require("../scripts/build-seed-sql.js");

test("sqlLiteral escapa comillas y nulos", () => {
  assert.equal(sqlLiteral("l'amico"), "'l''amico'");
  assert.equal(sqlLiteral(null), "NULL");
  assert.equal(sqlLiteral(undefined), "NULL");
  assert.equal(sqlLiteral(7), "7");
  assert.equal(sqlLiteral({ a: "it's" }), `'{"a":"it''s"}'::jsonb`);
});

test("el seed cubre cursos, niveles, unidades y lecciones en archivos pequeños", () => {
  const normalized = require("../database/content.normalized.json");
  const files = buildSeedFiles(normalized);
  const all = files.join("\n");
  const expectedRows = normalized.courses.length + normalized.levels.length +
    normalized.units.length + normalized.lessons.length;
  assert.equal(normalized.lessons.length, 1340);
  assert.equal((all.match(/^\('course-/gm) || []).length, expectedRows);
  assert.ok(all.includes("'course-it-es-a1-saludos-saludos-1'"));
  assert.ok(files.length > 1);
  assert.ok(files.every((sql) => Buffer.byteLength(sql) <= 450_000));
  assert.ok(files.every((sql) => sql.includes("ON CONFLICT (id) DO NOTHING")));
});

test("el orden respeta las dependencias entre tablas", () => {
  const all = buildSeedFiles(require("../database/content.normalized.json")).join("\n");
  const position = (table) => all.indexOf(`INSERT INTO ${table} `);
  assert.ok(position("courses") >= 0);
  assert.ok(position("courses") < position("levels"));
  assert.ok(position("levels") < position("units"));
  assert.ok(position("units") < position("lessons"));
});

test("el contenido normalizado respeta las restricciones únicas del esquema", () => {
  const normalized = require("../database/content.normalized.json");
  const duplicates = (rows, key) => rows.length - new Set(rows.map(key)).size;
  assert.equal(duplicates(normalized.levels, (row) => `${row.course_id}|${row.orden}`), 0);
  assert.equal(duplicates(normalized.units, (row) => `${row.level_id}|${row.orden}`), 0);
  assert.equal(duplicates(normalized.lessons, (row) => `${row.unit_id}|${row.orden}`), 0);
  assert.deepEqual(
    normalized.levels.filter((row) => row.course_id === "course-it-es").map((row) => `${row.code}:${row.orden}`),
    ["A1:1", "A2:2", "B1:3", "B2:4", "C1:5", "C2:6"]
  );
});
