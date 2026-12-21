// Network-only: never cache private orders or stale inventory.
self.addEventListener('install',()=>self.skipWaiting());
self.addEventListener('activate',event=>event.waitUntil(self.clients.claim()));
self.addEventListener('fetch',event=>{if(event.request.mode==='navigate'&&new URL(event.request.url).pathname.endsWith('/admin-hub.html'))event.respondWith(fetch(event.request).catch(()=>new Response('Tiệm Manager cần kết nối mạng. Vui lòng thử lại.',{headers:{'Content-Type':'text/plain; charset=utf-8'},status:503})));});