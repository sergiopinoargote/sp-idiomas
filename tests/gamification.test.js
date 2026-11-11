const test = require("node:test");
const assert = require("node:assert/strict");
const G = require("../gamification.js");

test("niveles", () => {
  assert.deepEqual([0, 49, 50, 199, 200, 450].map(G.levelFromXp), [1, 1, 2, 2, 3, 4]);
  assert.deepEqual(G.levelProgress(125), { level: 2, current: 75, needed: 150, percent: 50 });
});

test("xp por lección", () => {
  assert.equal(G.lessonXp({ firstTime: true, mistakes: 0 }), 15);
  assert.equal(G.lessonXp({ firstTime: true, mistakes: 3 }), 10);
  assert.equal(G.lessonXp({ firstTime: false, mistakes: 0 }), 0);
});

test("fecha local", () => {
  assert.equal(G.localDateKey(new Date(2026, 0, 5, 23, 59)), "2026-01-05");
});

test("racha", () => {
  const s = (lastActiveDate, streak = 4) => ({ streak, lastActiveDate });
  assert.equal(G.nextStreak(s(null, 0), "2026-11-11"), 1);
  assert.equal(G.nextStreak(s("2026-11-11"), "2026-11-11"), 4);
  assert.equal(G.nextStreak(s("2026-11-10"), "2026-11-11"), 5);
  assert.equal(G.nextStreak(s("2026-11-08"), "2026-11-11"), 1);
  assert.equal(G.nextStreak(s("2026-10-31"), "2026-11-01"), 5);
  assert.equal(G.nextStreak(s("2026-11-12"), "2026-11-11"), 4);
  assert.equal(G.displayStreak(s("2026-11-08"), "2026-11-11"), 0);
  assert.equal(G.displayStreak(s("2026-11-10"), "2026-11-11"), 4);
});

test("desbloqueo", () => {
  assert.equal(G.isUnlocked(0, []), true);
  assert.equal(G.isUnlocked(1, []), false);
  assert.equal(G.isUnlocked(1, [0]), true);
  assert.equal(G.isUnlocked(3, [0, 4]), true);
  assert.equal(G.isUnlocked(6, [0, 4]), false);
});

test("estado corrupto vuelve a valores por defecto", () => {
  const empty = { xp: 0, streak: 0, lastActiveDate: null, pending: [], syncedUserId: null, pendingTouch: false, syncedTz: null };
  for (const raw of [null, "x", [], { xp: -5, streak: "9", pending: "no" }, { xp: NaN }]) {
    assert.deepEqual(G.sanitizeState(raw), empty);
  }
  assert.deepEqual(
    G.sanitizeState({
      xp: 30.7, streak: 2, lastActiveDate: "2026-11-10",
      pending: [{ id: "a", mistakes: 1 }, { id: 5 }, { id: "a", mistakes: 0 }]
    }),
    {
      xp: 30, streak: 2, lastActiveDate: "2026-11-10", pending: [{ id: "a", mistakes: 1 }],
      syncedUserId: null, pendingTouch: false, syncedTz: null
    }
  );
});

test("applyCompletion no muta y solo premia la primera vez", () => {
  const before = G.sanitizeState({ xp: 40, streak: 1, lastActiveDate: "2026-11-10" });
  const first = G.applyCompletion(before, { firstTime: true, mistakes: 0, today: "2026-11-11" });
  assert.equal(first.xpGained, 15);
  assert.deepEqual([first.state.xp, first.state.streak, first.state.lastActiveDate], [55, 2, "2026-11-11"]);
  assert.equal(before.xp, 40);
  const again = G.applyCompletion(first.state, { firstTime: false, mistakes: 0, today: "2026-11-11" });
  assert.deepEqual([again.xpGained, again.state.xp, again.state.streak], [0, 55, 2]);
});

test("applyActivity mantiene la racha sin dar XP", () => {
  const state = G.applyActivity(G.sanitizeState({ xp: 40, streak: 3, lastActiveDate: "2026-11-10" }), "2026-11-11");
  assert.deepEqual([state.xp, state.streak, state.lastActiveDate], [40, 4, "2026-11-11"]);
});

test("la actividad pendiente de enviar sobrevive al guardado y solo acepta booleanos", () => {
  assert.equal(G.sanitizeState({ xp: 1, streak: 1, pendingTouch: true }).pendingTouch, true);
  assert.equal(G.sanitizeState({ xp: 1, streak: 1, pendingTouch: "sí" }).pendingTouch, false);
  const next = G.applyActivity(G.sanitizeState({ xp: 1, streak: 1, pendingTouch: true }), "2026-11-11");
  assert.equal(next.pendingTouch, true);
});

test("la zona horaria enviada se recuerda y solo acepta texto", () => {
  assert.equal(G.sanitizeState({ xp: 1, streak: 1, syncedTz: "America/Guayaquil" }).syncedTz, "America/Guayaquil");
  assert.equal(G.sanitizeState({ xp: 1, streak: 1, syncedTz: 5 }).syncedTz, null);
  assert.equal(G.sanitizeState(null).syncedTz, null);
});

test("una fecha de actividad muy adelantada no congela la racha para siempre", () => {
  // Reloj adelantado un año por error: la racha se conserva hoy, pero la fecha vuelve a hoy.
  const state = G.applyActivity(G.sanitizeState({ xp: 0, streak: 6, lastActiveDate: "2027-11-11" }), "2026-11-11");
  assert.deepEqual([state.streak, state.lastActiveDate], [6, "2026-11-11"]);
  // Un solo día de adelanto (cambio de zona horaria) se respeta tal cual.
  const near = G.applyActivity(G.sanitizeState({ xp: 0, streak: 6, lastActiveDate: "2026-11-12" }), "2026-11-11");
  assert.deepEqual([near.streak, near.lastActiveDate], [6, "2026-11-12"]);
});
