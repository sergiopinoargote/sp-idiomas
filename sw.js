const CACHE_NAME = "idiomas-app-v42";
const APP_ASSETS = [
  "./",
  "./index.html",
  "./style.css",
  "./curriculum-a1-it.js",
  "./curriculum-a1-en.js",
  "./curriculum-a1-pt.js",
  "./curriculum-a1-es.js",
  "./curriculum-a1-fr.js",
  "./curriculum-a1-de.js",
  "./curriculum-a1-zh.js",
  "./curriculum-a1-ja.js",
  "./curriculum-a1-ar.js",
  "./curriculum-a1-hi.js",
  "./curriculum-a2-it.js",
  "./curriculum-a2-other.js",
  "./curriculum-b1.js",
  "./curriculum-b2-c2.js",
  "./learning-resources.js",
  "./vendor/supabase.js",
  "./config.js",
  "./api.js",
  "./gamification.js",
  "./effects.js",
  "./speech.js",
  "./emoji.js",
  "./ui-i18n.js",
  "./licencias.html",
  "./privacidad.html",
  "./terminos.html",
  "./assets/scenes/saludos.svg",
  "./assets/scenes/datos.svg",
  "./assets/scenes/familia.svg",
  "./assets/scenes/trabajo.svg",
  "./assets/scenes/casa.svg",
  "./assets/scenes/transporte.svg",
  "./assets/scenes/compras.svg",
  "./assets/scenes/historias.svg",
  "./script.js",
  "./manifest.json",
  "./logo-sp-idiomas-192.png",
  "./logo-sp-idiomas-512.png"
];

self.addEventListener("install", (event) => {
  event.waitUntil(
    // "reload" salta la caché HTTP del navegador para no guardar archivos viejos.
    caches.open(CACHE_NAME).then((cache) =>
      cache.addAll(APP_ASSETS.map((asset) => new Request(asset, { cache: "reload" })))
    )
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((cacheNames) =>
      Promise.all(
        cacheNames
          .filter((cacheName) => cacheName.startsWith("idiomas-app-") && cacheName !== CACHE_NAME)
          .map((cacheName) => caches.delete(cacheName))
      )
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (event) => {
  const request = event.request;
  const requestUrl = new URL(request.url);

  if (request.method !== "GET" || requestUrl.origin !== self.location.origin) return;

  // Primero la red, para que cada cambio llegue al recargar; la caché solo cubre el modo sin conexión.
  // "no-cache" pregunta al servidor si el archivo cambió; si no, responde 304 sin descargarlo.
  const networkRequest = request.mode === "navigate"
    ? new Request(request.url, { cache: "no-cache", credentials: "same-origin" })
    : new Request(request, { cache: "no-cache" });

  event.respondWith(
    fetch(networkRequest).then((response) => {
      if (response.ok) {
        const copy = response.clone();
        caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
      }
      return response;
    }).catch(() =>
      caches.match(request).then((cached) =>
        cached || (request.mode === "navigate" ? caches.match("./index.html") : undefined)
      ).then((fallback) => fallback || Response.error())
    )
  );
});
