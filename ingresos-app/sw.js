const C='ingresos-cache-v1';
self.addEventListener('install',e=>self.skipWaiting());
self.addEventListener('activate',e=>e.waitUntil(self.clients.claim()));
self.addEventListener('fetch',e=>{
  const req=e.request;
  if(req.method!=='GET')return;
  e.respondWith(
    fetch(req).then(res=>{
      try{const c=res.clone();caches.open(C).then(cc=>cc.put(req,c)).catch(()=>{});}catch(_){}
      return res;
    }).catch(()=>caches.match(req).then(r=>r||caches.match('/')))
  );
});
