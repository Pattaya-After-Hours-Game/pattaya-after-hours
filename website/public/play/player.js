'use strict';
// A single bridge owns both visibility and page lifecycle events. No economy in JS.
let visibilityCallback;
const notifyVisibility = () => visibilityCallback?.(document.hidden);
const notifyHidden = () => visibilityCallback?.(true);
window.PattayaBrowser = {
  hidden: () => document.hidden,
  storage_unavailable: () => storageWarning("Game save storage is unavailable. Progress may last only for this session. Use a native download for reliable local saves."),
  listen(callback) {
    this.unlisten();
    visibilityCallback = callback;
    document.addEventListener('visibilitychange', notifyVisibility);
    window.addEventListener('pagehide', notifyHidden);
    window.addEventListener('pageshow', notifyVisibility);
    queueMicrotask(notifyVisibility);
  },
  unlisten() {
    document.removeEventListener('visibilitychange', notifyVisibility);
    window.removeEventListener('pagehide', notifyHidden);
    window.removeEventListener('pageshow', notifyVisibility);
    visibilityCallback = undefined;
  }
};
const $ = id => document.getElementById(id);
let engine;
function resizeCanvas() {
  const canvas = $("canvas");
  const scale = window.devicePixelRatio || 1;
  canvas.width = Math.round(canvas.clientWidth * scale);
  canvas.height = Math.round(canvas.clientHeight * scale);
}
new ResizeObserver(resizeCanvas).observe($("canvas"));
let started = false;
function storageWarning(message) {
  const notice = $('storage-warning');
  notice.replaceChildren(document.createTextNode(message));
  const close = document.createElement('button');
  close.type = 'button'; close.textContent = 'Dismiss';
  close.addEventListener('click', () => { notice.hidden = true; });
  notice.append(close); notice.hidden = false;
}
// Test an actual IndexedDB write, not just whether the API exists.
async function checkStorage() {
  try {
    await new Promise((resolve, reject) => {
      const timeout = setTimeout(() => reject(new Error('Storage timed out')), 4000);
      const request = indexedDB.open('pattaya-storage-check', 1);
      request.onupgradeneeded = () => request.result.createObjectStore('probe');
      request.onerror = () => { clearTimeout(timeout); reject(request.error); };
      request.onblocked = () => { clearTimeout(timeout); reject(new Error('Storage blocked')); };
      request.onsuccess = () => {
        const db = request.result;
        const transaction = db.transaction('probe', 'readwrite');
        transaction.objectStore('probe').put(true, 'available');
        transaction.oncomplete = () => { clearTimeout(timeout); db.close(); resolve(); };
        transaction.onerror = () => { clearTimeout(timeout); db.close(); reject(transaction.error); };
      };
    });
    if (navigator.storage?.persist) {
      const persistent = await navigator.storage.persist();
      if (!persistent) storageWarning('Browser storage is available, but not protected from automatic cleanup. Clearing site data also removes saves.');
    }
  } catch {
    storageWarning('Local storage is unavailable. Progress may last only for this session. Download the game for reliable local saves.');
  }
}
function failure(error) {
  console.error(error);
  $('loading').hidden = false;
  $('load-title').textContent = 'The street could not open.';
  $('status').textContent = 'Loading failed or this browser cannot run the game. Retry, or use a native download below.';
  $('progress').hidden = true;
  $('retry').hidden = false;
  $('start').hidden = true;
}
$('start').addEventListener('click', async () => {
  if (started) return;
  started = true;
  $('start').hidden = true;
  $('progress').hidden = false;
  $('status').textContent = 'Opening the Blue Hour…';
  void checkStorage();
  try {
    if (typeof Engine === 'undefined') throw new Error('Engine script did not load');
    engine = new Engine(window.PATTAYA_CONFIG);
    resizeCanvas();
    const missing = Engine.getMissingFeatures({threads:false});
    if (missing.length) throw new Error(`Missing browser features: ${missing.join(', ')}`);
    await engine.startGame({canvas:$('canvas'),onProgress(current,total) {
      if (total > 0) {
        $('progress').value = current / total * 100;
        $('status').textContent = `Loading game: ${Math.round(current / total * 100)}%`;
      } else $('progress').removeAttribute('value');
    },onExit:code => failure(new Error(`Game exited (${code})`))});
    $('loading').hidden = true;
    $('fullscreen').disabled = false;
    $('canvas').focus();
  } catch (error) { failure(error); }
});
$('retry').addEventListener('click', () => location.reload());
$('fullscreen').addEventListener('click', async () => {
  try {
    if (document.fullscreenElement) await document.exitFullscreen();
    else if ($('player').requestFullscreen) await $('player').requestFullscreen();
    else { $('storage-note').textContent = 'Fullscreen is unavailable in this browser. Landscape mode gives the game more room.'; $('storage-note').hidden = false; }
  } catch { $('storage-note').textContent = 'Fullscreen was declined by the browser. You can keep playing here.'; $('storage-note').hidden = false; }
});
document.addEventListener('fullscreenchange', () => { $('fullscreen').textContent = document.fullscreenElement ? 'Exit fullscreen' : 'Fullscreen'; });
$('save-info').addEventListener('click', () => {
  $('storage-note').hidden = !$('storage-note').hidden;
  $('save-info').setAttribute('aria-expanded', String(!$('storage-note').hidden));
});
