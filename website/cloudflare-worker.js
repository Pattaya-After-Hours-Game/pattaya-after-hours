// Build-time manifest contains only allowlisted paths. No dynamic upstream input.
const packages = __PACKAGES__;
const history = __HISTORY__;
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.hostname === 'www.pattayakings.com') {
      url.hostname = 'pattayakings.com';
      return Response.redirect(url.toString(), 301);
    }
    const item = packages[url.pathname];
    if (!item) {
      const build = /^\/play\/releases\/([a-f0-9]{20})\//.exec(url.pathname)?.[1];
      if (build && history[build]) {
        // Immutable earlier Pages deployment: old open tabs never mix builds.
        const old = new URL(url.pathname, history[build]);
        return fetch(new Request(old, request));
      }
      return env.ASSETS.fetch(request);
    }
    if (!['GET','HEAD'].includes(request.method)) return new Response('Method not allowed', {status:405,headers:{Allow:'GET, HEAD'}});
    const headers = new Headers({
      'Content-Type':item.type,
      'Content-Length':String(item.size),
      'Cache-Control':'public, max-age=31536000, immutable',
      'ETag':`"${item.sha256}"`,
      'X-Content-Type-Options':'nosniff',
      'Access-Control-Allow-Origin':'*'
    });
    if (item.encoding) headers.set('Content-Encoding', item.encoding);
    if (request.headers.get('If-None-Match') === headers.get('ETag')) return new Response(null, {status:304,headers});
    if (request.method === 'HEAD') return new Response(null, {headers});
    // Fetch all headers before returning 200, but stream bodies with backpressure.
    const pieces = await Promise.all(item.parts.map(path => env.ASSETS.fetch(new Request(new URL(path,url),{method:'GET'}))));
    if (pieces.some(piece => !piece.ok || !piece.body)) {
      await Promise.all(pieces.map(piece => piece.body?.cancel()));
      return new Response('Game payload unavailable. Reload to retry.', {status:503,headers:{'Cache-Control':'no-store'}});
    }
    let index = 0;
    let reader = pieces[0].body.getReader();
    const stream = new ReadableStream({
      async pull(controller) {
        try {
          while (index < pieces.length) {
            const {done,value} = await reader.read();
            if (!done) { controller.enqueue(value); return; }
            reader.releaseLock();
            index++;
            if (index < pieces.length) reader = pieces[index].body.getReader();
          }
          controller.close();
        } catch(error) { controller.error(error); }
      },
      async cancel(reason) {
        await reader.cancel(reason);
        for (let i = index+1; i < pieces.length; i++) await pieces[i].body.cancel(reason);
      }
    });
    return new Response(stream, {headers,encodeBody:'manual'});
  }
};
