// Genera database/seed/seed-content-NN.sql con cursos, niveles, unidades y lecciones
// a partir de database/content.normalized.json. Uso: node scripts/build-seed-sql.js
const fs = require("node:fs");
const path = require("node:path");

const TABLES = [
  ["courses", ["id", "title", "source_language", "target_language", "metadata"]],
  ["levels", ["id", "course_id", "code", "orden", "metadata"]],
  ["units", ["id", "level_id", "titulo", "orden", "can_do", "metadata"]],
  ["lessons", ["id", "unit_id", "titulo", "contenido_md", "objetivo", "orden", "minutos", "metadata"]]
];

function sqlLiteral(value) {
  if (value === null || value === undefined) return "NULL";
  if (typeof value === "number") {
    if (!Number.isFinite(value)) throw new Error(`Número no válido para SQL: ${value}`);
    return String(value);
  }
  if (typeof value === "boolean") return value ? "TRUE" : "FALSE";
  if (typeof value === "object") return `'${JSON.stringify(value).replaceAll("'", "''")}'::jsonb`;
  return `'${String(value).replaceAll("'", "''")}'`;
}

function statement(table, columns, rows) {
  return `INSERT INTO ${table} (${columns.join(", ")}) VALUES\n${rows.join(",\n")}\nON CONFLICT (id) DO NOTHING;\n`;
}

// Devuelve el contenido de cada archivo; ninguno supera maxBytes salvo por el cierre de una sentencia.
function buildSeedFiles(normalized, maxBytes = 400_000) {
  const files = [];
  let current = "";
  const flushFile = () => {
    if (current) files.push(current);
    current = "";
  };

  for (const [table, columns] of TABLES) {
    let rows = [];
    let rowsBytes = 0;
    const flushRows = () => {
      if (rows.length) current += statement(table, columns, rows);
      rows = [];
      rowsBytes = 0;
    };
    for (const record of normalized[table]) {
      const row = `(${columns.map((column) => sqlLiteral(record[column])).join(", ")})`;
      const rowBytes = Buffer.byteLength(row) + 2;
      if (Buffer.byteLength(current) + rowsBytes + rowBytes > maxBytes && (rows.length || current)) {
        flushRows();
        flushFile();
      }
      rows.push(row);
      rowsBytes += rowBytes;
    }
    flushRows();
  }
  flushFile();
  return files;
}

if (require.main === module) {
  const root = path.join(__dirname, "..");
  const normalized = JSON.parse(fs.readFileSync(path.join(root, "database", "content.normalized.json"), "utf8"));
  const outputDirectory = path.join(root, "database", "seed");
  fs.rmSync(outputDirectory, { recursive: true, force: true });
  fs.mkdirSync(outputDirectory, { recursive: true });
  const files = buildSeedFiles(normalized);
  files.forEach((sql, index) => {
    const name = `seed-content-${String(index + 1).padStart(2, "0")}.sql`;
    fs.writeFileSync(path.join(outputDirectory, name), sql);
  });
  console.log(`Generados ${files.length} archivos en database/seed/`);
}

module.exports = { sqlLiteral, buildSeedFiles };
