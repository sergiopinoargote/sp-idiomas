// Escenarios de sincronización para ejecutar en la consola del navegador (o con Playwright)
// sobre la app servida en local y con SUPABASE_ANON_KEY vacía. Sustituyen Supabase por un
// servidor simulado en memoria y devuelven un objeto { nombre: true | false }.
// Uso en consola: pega este archivo y ejecuta `await runSyncScenarios()`.
async function runSyncScenarios() {
  const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));
  const results = {};
  const today = Gamification.localDateKey(new Date());
  const server = {
    xp: 0, streak: 0, last: null, done: new Set(), calls: [],
    offline: false, sessionMissing: false, profileDelay: 0, user: { id: "u-1", email: "ana@example.com" }, listeners: []
  };
  const net = () => {
    if (server.offline) throw new TypeError("Failed to fetch");
  };
  const fake = {
    auth: {
      getSession: async () => ({
        data: { session: server.user && !server.sessionMissing ? { user: server.user } : null }
      }),
      onAuthStateChange: (callback) => server.listeners.push(callback),
      signInWithOtp: async () => ({ data: {}, error: null }),
      // Igual que supabase-js: borra la sesión local y después informa del fallo de red.
      signOut: async () => {
        server.user = null;
        return { error: server.offline ? { message: "Failed to fetch" } : null };
      }
    },
    rpc: async (name, args) => {
      net();
      server.calls.push(name);
      if (name === "complete_lesson") {
        let gain = 0;
        if (!server.done.has(args.p_lesson_id)) {
          server.done.add(args.p_lesson_id);
          gain = 10 + (args.p_mistakes <= 0 ? 5 : 0);
        }
        server.xp += gain;
        server.streak = Math.max(server.streak, 1);
        server.last = today;
        return { data: [{ total_xp: server.xp, xp_gained: gain, streak: server.streak }], error: null };
      }
      if (name === "touch_streak") {
        server.streak = Math.max(server.streak, 1);
        server.last = today;
        return { data: [{ streak: server.streak }], error: null };
      }
      return { data: null, error: null };
    },
    from: () => {
      const query = {
        select: () => query, not: () => query, order: () => query,
        range: async () => {
          net();
          return { data: [...server.done].map((lesson_id) => ({ lesson_id })), error: null };
        },
        maybeSingle: async () => {
          net();
          await wait(server.profileDelay);
          return {
            data: { display_name: null, xp: server.xp, streak_current: server.streak, last_active_date: server.last },
            error: null
          };
        }
      };
      return query;
    }
  };
  const drive = () => {
    let guard = 0;
    while (!screens.lesson.hidden && guard++ < 300) {
      const current = activeSteps[currentStepIndex];
      if (!checkBtn.hidden && !answeredCorrectly) {
        selectedAnswer = current.step.type === "dialogue" ? "correct" : current.step.answer;
        verifyAnswer();
      }
      continueLesson();
    }
  };
  const nextLessonId = () =>
    availableLessons.find(({ lesson }) => !progress.completedLessons.includes(lesson.id)).lesson.id;
  const storedGame = () => JSON.parse(localStorage.getItem("idiomas-sp-game-v1"));

  APP_CONFIG.SUPABASE_ANON_KEY = "clave-de-prueba";
  window.supabase = { createClient: () => fake };
  openCourse("it");

  // Preparación: una lección como invitado y primera sincronización con la cuenta.
  startLesson(nextLessonId());
  drive();
  document.getElementById("completeContinue").click();
  await syncNow();
  results.primeraSincronizacionSubeLoLocal = server.done.size === progress.completedLessons.length;

  // C1: arranque sin conexión con el token caducado (la sesión no se puede leer).
  server.offline = true;
  server.sessionMissing = true;
  setCurrentUser(null);
  await syncNow();
  startLesson(nextLessonId());
  drive();
  await wait(50);
  const offlineXp = storedGame().xp;
  document.getElementById("completeContinue").click();
  server.offline = false;
  server.sessionMissing = false;
  window.dispatchEvent(new Event("online"));
  await wait(300);
  results.leccionSinConexionLlegaAlServidor = server.done.size === progress.completedLessons.length;
  results.xpNoRetrocedeAlReconectar = storedGame().xp >= offlineXp && storedGame().xp === server.xp;

  // I5: la pantalla final aparece al instante aunque el servidor tarde.
  const originalRpc = fake.rpc;
  fake.rpc = async (name, args) => {
    await wait(400);
    return originalRpc(name, args);
  };
  startLesson(nextLessonId());
  drive();
  await wait(30);
  results.pantallaFinalNoEsperaAlServidor = !screens.complete.hidden;
  await wait(900);
  fake.rpc = originalRpc;
  document.getElementById("completeContinue").click();
  results.leccionLentaTambienLlega = server.done.size === progress.completedLessons.length;

  // I3: un fallo con el dispositivo «en línea» se reintenta sin esperar al evento online.
  let failOnce = true;
  fake.rpc = async (name, args) => {
    if (failOnce && name === "complete_lesson") {
      failOnce = false;
      throw new TypeError("Failed to fetch");
    }
    return originalRpc(name, args);
  };
  startLesson(nextLessonId());
  drive();
  await wait(100);
  document.getElementById("completeContinue").click();
  document.dispatchEvent(new Event("visibilitychange"));
  await wait(300);
  fake.rpc = originalRpc;
  results.pendienteSeReintentaAlVolverALaApp = storedGame().pending.length === 0 &&
    server.done.size === progress.completedLessons.length;

  // I6: un repaso sin conexión mantiene la racha en el servidor al reconectar.
  server.calls.length = 0;
  server.offline = true;
  isFinishing = false;
  finishReview();
  await wait(50);
  server.offline = false;
  window.dispatchEvent(new Event("online"));
  await wait(300);
  results.repasoSinConexionSeRegistraLuego = server.calls.includes("touch_streak");

  // I2: una sincronización en curso no devuelve los datos de la cuenta tras salir.
  server.profileDelay = 150;
  const inFlight = syncNow();
  await wait(20);
  await signOutAccount();
  await inFlight;
  await wait(200);
  results.salirDuranteSincronizacionDejaElJuegoVacio = storedGame().xp === 0 && storedGame().pending.length === 0;
  server.profileDelay = 0;

  // I1: salir sin conexión también limpia el dispositivo.
  server.user = { id: "u-1", email: "ana@example.com" };
  await syncNow();
  server.offline = true;
  await signOutAccount();
  results.salirSinConexionLimpiaElDispositivo = storedGame().xp === 0 &&
    storedGame().syncedUserId === null && accountButton.textContent === "Guardar mi progreso";

  // Dispositivo compartido: una segunda cuenta no recibe las lecciones de la primera.
  server.offline = false;
  const firstAccountLessons = server.done.size;
  server.user = { id: "u-2", email: "luis@example.com" };
  server.done = new Set();
  server.xp = 0;
  server.streak = 0;
  server.last = null;
  await syncNow();
  results.otraCuentaNoHeredaElProgreso = firstAccountLessons > 0 && server.done.size === 0 &&
    progress.completedLessons.length === 0 && storedGame().xp === 0;

  // Las lecciones bloqueadas se pueden enfocar y explican por qué lo están.
  openCourse("it");
  const locked = document.querySelector(".lesson-card.lesson-locked");
  locked.focus();
  locked.click();
  results.leccionBloqueadaEsEnfocableYNoSeAbre = document.activeElement === locked && !locked.disabled &&
    locked.getAttribute("aria-disabled") === "true" && locked.getAttribute("aria-label").includes("bloqueada") &&
    screens.lesson.hidden;

  // Otra pestaña guarda progreso y XP: esta lo refleja sin recargar.
  const firstLessonId = availableLessons[0].lesson.id;
  localStorage.setItem(storageKey, JSON.stringify({ completedLessons: [firstLessonId], reviewIds: [] }));
  window.dispatchEvent(new StorageEvent("storage", { key: storageKey }));
  localStorage.setItem("idiomas-sp-game-v1", JSON.stringify({ ...storedGame(), xp: 15, streak: 1, lastActiveDate: today }));
  window.dispatchEvent(new StorageEvent("storage", { key: "idiomas-sp-game-v1" }));
  results.otraPestanaActualizaEsta = progress.completedLessons.includes(firstLessonId) &&
    document.getElementById("hudXp").textContent.includes("15") &&
    document.querySelectorAll(".lesson-card.lesson-done").length === 1;

  return results;
}
