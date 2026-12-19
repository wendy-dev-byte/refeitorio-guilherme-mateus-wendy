// =====================================================================
// Service Worker — o "garçom" que fica entre o app e a internet.
// Estratégias:
//  • Arquivos do app (HTML, CSS, JS, ícones): CACHE PRIMEIRO
//  • Chamadas à API (dados do banco):        REDE PRIMEIRO (sem cache aqui;
//    o app guarda a última cópia do cardápio no localStorage)
// Mude a versão sempre que alterar algum arquivo do app!
// =====================================================================
const VERSAO = 'refeitorio-v3';
const ARQUIVOS_APP = [
  './',
  './index.html',
  './offline.html',
  './css/estilo.css',
  './js/app.js',
  './manifest.webmanifest',
  './icons/icon-192.png',
  './icons/icon-512.png'
];

// 1) INSTALAÇÃO: baixa e guarda os arquivos do app
self.addEventListener('install', (evento) => {
  evento.waitUntil(
    caches.open(VERSAO).then((cache) => cache.addAll(ARQUIVOS_APP))
  );
  self.skipWaiting();
});

// 2) ATIVAÇÃO: apaga caches de versões antigas
self.addEventListener('activate', (evento) => {
  evento.waitUntil(
    caches.keys().then((nomes) =>
      Promise.all(nomes.filter((n) => n !== VERSAO).map((n) => caches.delete(n)))
    )
  );
  self.clients.claim();
});

// 3) BUSCA: intercepta cada requisição do app
self.addEventListener('fetch', (evento) => {
  const req = evento.request;
  if (req.method !== 'GET') return;                 // POST (reservas) vai direto à rede

  if (req.url.includes('/api/')) {                  // dados: rede primeiro
    evento.respondWith(
      fetch(req).catch(() => new Response(
        JSON.stringify({ erro: 'Você está offline.' }),
        { status: 503, headers: { 'Content-Type': 'application/json' } }
      ))
    );
    return;
  }

  evento.respondWith(                               // app: cache primeiro
    caches.match(req).then((emCache) =>
      emCache || fetch(req).catch(() => caches.match('./offline.html'))
    )
  );
});