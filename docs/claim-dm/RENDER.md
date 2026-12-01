# Render dei blocchi claim — regola vigente (dal 30/11/2026)

**Il render segue SOLO lo stato dei blocchi replicato dal CRM in D1. Nessun flag env governa il render.**
Il gate `CLAIM_RENDER_ATTIVO` (`functions/_lib/claim-render.js`, `renderAttivo` + ramo in `servePagina`) e' stato eliminato:
se la variabile e' ancora presente nel dashboard Cloudflare Pages e' ignorata e va rimossa.

| Stato effettivo del blocco | Cosa serve la landing |
|---|---|
| ORIGINALE | contenuto del template statico (D1 `versione_originale` se presente, altrimenti il template com'e') |
| TRANSITORIA | `versione_transitoria` da D1 |
| AUTORIZZATA | `versione_autorizzata` da D1 (+ riferimento al provvedimento se completo); se vuota/non pubblicabile -> catena su TRANSITORIA |
| testo D1 assente o vuoto per lo stato effettivo | **fail-closed: template statico per quel blocco** (`statico=true`, `motivo_fallback`), mai blocco vuoto, mai pagina rotta |
| replica assente o piu' vecchia di `freschezza_ore` (24 h) | trattata come TRANSITORIA (mai ORIGINALE per default) |
| D1/asset non disponibili | stale-if-error dalla cache (fino a `stale_max_ore`), altrimenti 503 neutra |

- JSON-LD Product/MedicalDevice/Offer: emesso solo se EC-03 e' ORIGINALE.
- Pagine gestite (3): `/`, `/come-funziona-bracciale-ecura/`, `/guida-cadute-anziani/`. Blocchi (5): EC-01, EC-02, EC-03, EC-05, EC-06 (EC-04 ritirato il 30/11, pagina confronto rimossa; EC-12 ritirato l'01/12: `/guida-dispositivi-medici-teleassistenza/` e `/bracciale-anziani-detraibile/` servite con HTTP 410). Regioni marcate solo in home (EC-01, EC-03, EC-05).
- Fail-safe capture invariato: se `capture-original` fallisce il blocco ORIGINALE non viene pubblicato dal CRM.
- Le commutazioni di stato sono decisione del titolare dal pannello `/admin/claim-dm`; nessuno stato va forzato dal codice o dall'infrastruttura.
- Attenzione: in TRANSITORIA/AUTORIZZATA i testi D1 sono pubblicati cosi' come sono (i controlli `controllaPubblicabilita` sono solo avvisi per TRANSITORIA). Verificarli dal pannello prima di commutare.
