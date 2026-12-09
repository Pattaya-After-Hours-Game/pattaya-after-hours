// Build-time manifest contains only allowlisted paths. No dynamic upstream input.
const packages = __PACKAGES__;
const history = __HISTORY__;
export default {
  async fetch(request, env, ctx) {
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
    // Keep byte pumping in the runtime: per-chunk JavaScript can exhaust the
    // Pages CPU allowance during a full game download. Enforce the exact size
    // so an interrupted transfer cannot look like a successful shorter file.
    const {readable,writable} = new FixedLengthStream(item.size);
    ctx.waitUntil((async () => {
      try {
        for (let i = 0; i < pieces.length; i++) {
          await pieces[i].body.pipeTo(writable, {preventClose:i < pieces.length-1});
        }
      } catch(error) {
        await Promise.allSettled(pieces.filter(piece => !piece.body.locked).map(piece => piece.body.cancel(error)));
        await writable.abort(error).catch(() => {});
      }
    })());
    return new Response(readable, {headers,encodeBody:'manual'});
  }
};
