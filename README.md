# eCura Landing — Cloudflare Pages

Replica della landing pubblica di ecura.it con form proprietario (no HubSpot).
I lead vengono inviati direttamente al CRM TeleMedCare.

## Stack
- HTML/CSS/JS vanilla — nessun framework, massima velocità
- Bootstrap 5.3 — layout responsive
- Cloudflare Pages Functions — backend serverless per il form
- Cloudflare Turnstile — CAPTCHA senza frizione

## Deploy
1. Push su GitHub → Cloudflare Pages si aggiorna automaticamente
2. Branch `main` = produzione (ecura.it)

## Env Vars (Cloudflare Pages → Settings → Variables)

| Variabile | Descrizione | Esempio |
|---|---|---|
| `CRM_ENDPOINT` | URL endpoint pubblico CRM | `https://telemedcare-v12.pages.dev/api/leads/public` |
| `CRM_API_KEY` | API key per autenticarsi al CRM | `your-secret-key` |
| `TURNSTILE_SECRET_KEY` | Cloudflare Turnstile secret | `0x4AAAA...` |
| `CORS_ORIGIN` | Origine CORS permessa | `https://www.ecura.it` |

## Claim DM (stato dei claim pubblicitari)

Ogni blocco di claim ha tre versioni in D1 (`claim_blocks`): ORIGINALE, TRANSITORIA, AUTORIZZATA. Lo **stato** lo decide il CRM TeleMedCare e viene replicato qui; i **testi** si modificano solo in `/admin/dashboard` ("Claim pubblicitari DM"), con motivo obbligatorio e revisioni ripristinabili.

**Render.** Le pagine con blocchi passano da una Pages Function (`functions/**/index.js` -> `functions/_lib/claim-render.js`), che legge solo D1. I template in `public/` contengono solo i marcatori `<!--claim:EC-XX-->...<!--/claim:EC-XX-->` attorno alla regione del blocco: i testi non sono nel codice. Nessuna logica lato client.

| Stato replicato | Testo emesso |
|---|---|
| ORIGINALE | `versione_originale`; se vuota il blocco non sostituisce nulla (resta il contenuto statico del template) |
| TRANSITORIA | `versione_transitoria`; se vuota nessun output |
| AUTORIZZATA | `versione_autorizzata`; se assente o non pubblicabile, TRANSITORIA |
| mancante o piu' vecchio di 24 h | TRANSITORIA (mai ORIGINALE per default) |

Il JSON-LD `MedicalDevice` / `Product` / `offers` e' emesso solo se EC-03 emette ORIGINALE. Il riferimento all'autorizzazione compare solo con `numero_provvedimento` e `data_autorizzazione` entrambi compilati (formato in `claim_config.formato_riferimento_autorizzazione`).

**Se D1 non risponde:** si serve l'ultima pagina buona dalla cache (fino a `stale_max_ore`, 24 h); senza cache, pagina di errore 503 neutra. Mai ORIGINALE, nessun messaggio al pubblico. Un purge fallito o non configurato imposta `purge_pending=1` e il purge successivo invalida tutte le pagine.

**Nessun interruttore env.** Il render delle pagine gestite segue SOLO lo stato dei blocchi replicato dal CRM in D1 (la variabile `CLAIM_RENDER_ATTIVO` e' stata eliminata il 30/11/2026 e, se ancora presente nel dashboard, e' ignorata e va rimossa): ORIGINALE = template statico, TRANSITORIA/AUTORIZZATA = testo D1; testo D1 assente o vuoto = template statico per quel blocco (fail-closed, mai blocco vuoto). Vedi `docs/claim-dm/RENDER.md`.

**Secret** (Cloudflare Pages): `CLAIM_SYNC_TOKEN` (CRM -> landing), `CF_ZONE_ID` e `CF_PURGE_TOKEN` (purge cache). Per la riconciliazione: `CRM_BASE_URL` e `CRM_CLAIM_TOKEN`.

**Endpoint interni** (Bearer `CLAIM_SYNC_TOKEN`): `POST /internal/claim-blocks/sync`, `GET /internal/claim-blocks/health`, `POST /internal/claim-blocks/purge`, `POST /internal/claim-blocks/riconcilia`.

**Principio ORIGINALE ("al primo giro vince il sito, poi vince D1")**: `POST /internal/claim-blocks/capture-original` (Bearer `CLAIM_SYNC_TOKEN`, body opzionale `{block_ids:[...]}`) legge i template di bordo (regioni `<!--claim:EC-XX-->`), li confronta byte per byte con `versione_originale` e, solo dove differiscono, sovrascrive D1 con revisione (`sistema/sync-originale`, tipo `sync_originale`) e invalida le pagine. Esito per blocco: `invariato` | `aggiornato` | `non_mappato` (EC-02, EC-06) | `errore`. Idempotente: un secondo giro senza modifiche ai template non scrive nulla. Il CRM la chiama prima del sync quando lo stato salvato e' ORIGINALE; con TRANSITORIA/AUTORIZZATA non viene eseguita.

**Seed e script** (`scripts/claim-dm/`): `seed.mjs` (tabella di controllo; con `--sql` scrive `docs/claim-dm/_private/seed.sql`, ignorato da git), `inserisci-marker.mjs`, `genera-blocchi.mjs`, `census.mjs`. ORIGINALE si estrae solo dallo snapshot live in `docs/claim-dm/snapshot-live-*`, mai dal campo `elemento_originale_rilevato` della matrice. Il seed e' idempotente: non tocca i blocchi gia' presenti. EC-02 e EC-06 non hanno ancora una regione mappata e restano inerti.

Seed di produzione (dopo il merge e dopo aver impostato i secret): `npx wrangler d1 execute ecura-landing-db --remote --file docs/claim-dm/_private/seed.sql`.

Test: `npm test`.

## Env Vars da aggiungere nell'HTML (build-time)
Sostituire `__TURNSTILE_SITE_KEY__` nell'HTML con la site key Turnstile pubblica.

## Struttura
```
public/
  index.html          ← Landing completa
  css/style.css       ← Stili fedeli all'originale
  js/main.js          ← Form submit, UTM, UI
  _headers            ← Security headers
  _redirects          ← index.php → /
functions/
  api/
    submit-lead.js    ← POST handler → CRM
wrangler.toml
```

## CRM — Endpoint pubblico richiesto
L'endpoint `POST /api/leads/public` deve essere abilitato su telemedcare-v12.pages.dev.
Vedi `CRM_ENDPOINT` nelle env vars.
