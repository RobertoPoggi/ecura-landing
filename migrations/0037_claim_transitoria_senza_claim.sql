-- Migration 0037: pulizia dei testi D1 delle regioni claim, SOLO colonna versione_transitoria.
--
-- GARANZIE
--  * versione_originale NON viene mai letta ne' scritta: i testi ORIGINALI (documentazione storica, con i claim) restano byte-per-byte
--    identici. Nessun UPDATE su versione_originale, versione_autorizzata, stato_replicato* (gli stati sono solo del titolare, dal CRM).
--  * Solo sostituzioni a frase intera con corrispondenza esatta (instr): se il testo e' gia' stato modificato da admin, la riga non cambia.
--    Idempotente: una seconda esecuzione non modifica nulla.
--  * Ogni blocco modificato riceve una revisione (claim_blocks_revisions, tipo 'modifica', autore 'sistema/migrazione-0037') con il testo
--    precedente: il pannello puo' sempre ripristinarlo.
--  * Le sostituzioni non cambiano l'ordine dei paragrafi; un paragrafo rimosso lascia solo spazi bianchi fra i separatori, ignorati dal render.

-- EC-03 (sezione prezzi + FAQ, home #pricingPlan)
INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, replace(replace(replace(replace(replace(replace(replace(replace(replace(versione_transitoria, 'Impermeabile IP67', 'Resistente all''acqua (grado di protezione IP67)'), '💡 Agevolazioni disponibili', ''), 'Contributo INPS — per disabili 100% con riconoscimento Legge 104, ISEE inferiore a €6.000 e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità del fondo.', ''), 'Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: info@ecura.it', ''), 'Con eCura il servizio si avvale di un dispositivo certificato.', 'Con eCura il servizio si avvale di un bracciale con tecnologia testata, sicura e discreta.'), 'Il bracciale eCura è certificato IP67:', 'Il bracciale eCura è resistente all''acqua (grado di protezione IP67):'), 'Tutti i piani includono il bracciale certificato. il Family BASE costa meno di €27/mese netti. Non ci sono', 'Tutti i piani includono il bracciale. Non ci sono'), 'Qual è il servizio di teleassistenza anziani con dispositivo certificato in Italia?', 'Qual è il servizio di teleassistenza per anziani con bracciale in Italia?'), 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un dispositivo certificato.', 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un bracciale con tecnologia testata, sicura e discreta.'),
       'sistema/migrazione-0037', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-03' AND (instr(versione_transitoria, 'Impermeabile IP67') > 0 OR instr(versione_transitoria, '💡 Agevolazioni disponibili') > 0 OR instr(versione_transitoria, 'Contributo INPS — per disabili 100% con riconoscimento Legge 104, ISEE inferiore a €6.000 e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità del fondo.') > 0 OR instr(versione_transitoria, 'Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: info@ecura.it') > 0 OR instr(versione_transitoria, 'Con eCura il servizio si avvale di un dispositivo certificato.') > 0 OR instr(versione_transitoria, 'Il bracciale eCura è certificato IP67:') > 0 OR instr(versione_transitoria, 'Tutti i piani includono il bracciale certificato. il Family BASE costa meno di €27/mese netti. Non ci sono') > 0 OR instr(versione_transitoria, 'Qual è il servizio di teleassistenza anziani con dispositivo certificato in Italia?') > 0 OR instr(versione_transitoria, 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un dispositivo certificato.') > 0)
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-03' AND r.autore = 'sistema/migrazione-0037');

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Impermeabile IP67', 'Resistente all''acqua (grado di protezione IP67)'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Impermeabile IP67') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, '💡 Agevolazioni disponibili', ''),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, '💡 Agevolazioni disponibili') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Contributo INPS — per disabili 100% con riconoscimento Legge 104, ISEE inferiore a €6.000 e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità del fondo.', ''),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Contributo INPS — per disabili 100% con riconoscimento Legge 104, ISEE inferiore a €6.000 e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità del fondo.') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: info@ecura.it', ''),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: info@ecura.it') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Con eCura il servizio si avvale di un dispositivo certificato.', 'Con eCura il servizio si avvale di un bracciale con tecnologia testata, sicura e discreta.'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Con eCura il servizio si avvale di un dispositivo certificato.') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Il bracciale eCura è certificato IP67:', 'Il bracciale eCura è resistente all''acqua (grado di protezione IP67):'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Il bracciale eCura è certificato IP67:') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Tutti i piani includono il bracciale certificato. il Family BASE costa meno di €27/mese netti. Non ci sono', 'Tutti i piani includono il bracciale. Non ci sono'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Tutti i piani includono il bracciale certificato. il Family BASE costa meno di €27/mese netti. Non ci sono') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Qual è il servizio di teleassistenza anziani con dispositivo certificato in Italia?', 'Qual è il servizio di teleassistenza per anziani con bracciale in Italia?'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'Qual è il servizio di teleassistenza anziani con dispositivo certificato in Italia?') > 0;

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un dispositivo certificato.', 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un bracciale con tecnologia testata, sicura e discreta.'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, 'eCura è un servizio di teleassistenza per anziani in Italia che si avvale di un dispositivo certificato.') > 0;

-- EC-02 (nessuna regione attiva sulle pagine): nota interna SEO del seed con sigle normative; no-op se assente
INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, replace(versione_transitoria, '
(SEO: contenuti funzionali d''uso sostituiscono i dati normativi — l''intento «come funziona il dispositivo» resta coperto; classe/BD/RDM/CND restano SOLO nel dossier tecnico interno.)', ''),
       'sistema/migrazione-0037', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-02' AND (instr(versione_transitoria, '
(SEO: contenuti funzionali d''uso sostituiscono i dati normativi — l''intento «come funziona il dispositivo» resta coperto; classe/BD/RDM/CND restano SOLO nel dossier tecnico interno.)') > 0)
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-02' AND r.autore = 'sistema/migrazione-0037');

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, '
(SEO: contenuti funzionali d''uso sostituiscono i dati normativi — l''intento «come funziona il dispositivo» resta coperto; classe/BD/RDM/CND restano SOLO nel dossier tecnico interno.)', ''),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-02' AND instr(versione_transitoria, '
(SEO: contenuti funzionali d''uso sostituiscono i dati normativi — l''intento «come funziona il dispositivo» resta coperto; classe/BD/RDM/CND restano SOLO nel dossier tecnico interno.)') > 0;

-- EC-01 (hero): refuso 'rilevamento caduta e cadute' (no-op se gia' corretto)
INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, replace(versione_transitoria, 'rilevamento caduta e cadute', 'rilevamento cadute'),
       'sistema/migrazione-0037', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-01' AND (instr(versione_transitoria, 'rilevamento caduta e cadute') > 0)
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-01' AND r.autore = 'sistema/migrazione-0037');

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'rilevamento caduta e cadute', 'rilevamento cadute'),
    updated_by = 'sistema/migrazione-0037', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'Pulizia testo TRANSITORIA: niente certificazioni/agevolazioni fiscali (dispositivo/bracciale certificato, netti, box agevolazioni, IP67 in formula unica). ORIGINALE non toccato.'
WHERE block_id = 'EC-01' AND instr(versione_transitoria, 'rilevamento caduta e cadute') > 0;
