/**
 * Pagina ritirata: la URL e ogni sotto-percorso (es. /index.html) rispondono HTTP 410 (Gone).
 * Nessun redirect, nessun link verso altri contenuti. Vedi anche functions/blog/[[]slug].js.
 */
export function onRequest() {
  const body = '<!DOCTYPE html><html lang="it"><head><meta charset="UTF-8">' +
    '<meta name="robots" content="noindex,nofollow,noarchive">' +
    '<title>Contenuto non più disponibile - eCura</title></head>' +
    '<body style="font-family:system-ui,sans-serif;max-width:560px;margin:15vh auto;padding:0 20px;color:#333">' +
    '<h1 style="font-size:1.4rem">Contenuto non più disponibile</h1>' +
    '<p>La pagina richiesta è stata rimossa in modo permanente.</p></body></html>';
  return new Response(body, {
    status: 410,
    headers: {
      'Content-Type': 'text/html;charset=UTF-8',
      'X-Robots-Tag': 'noindex, nofollow, noarchive',
      'Cache-Control': 'public, max-age=300',
    },
  });
}
