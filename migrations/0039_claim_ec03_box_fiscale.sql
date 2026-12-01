-- Migration 0039: EC-03 TRANSITORIA, regola aggiornata dal titolare: IVA 4% e Contributo INPS (informazioni fiscali generiche) ammessi.
--
-- GARANZIE
--  * Solo versione_transitoria di EC-03. versione_originale / versione_autorizzata / stato_replicato* NON vengono mai letti ne' scritti.
--  * Due sostituzioni a frase/blocco intero con corrispondenza esatta sul testo HTML gia' live (0038); il resto del testo (anche eventuali
--    modifiche fatte da admin dopo) resta com'e'. Se le frasi non ci sono piu', non cambia nulla. Idempotente (il box non viene reinserito).
--  * 1) riga IVA: "Tutti gli importi sono IVA esclusa" -> "Tutti gli importi sono al netto dell'IVA 22% o 4% (per disabili 100% con legge 104)".
--    2) box "Agevolazioni fiscali disponibili": IVA ridotta 4% (L.104, Tabella A Parte II DPR 633/72, SENZA dispositivo medico/Classe IIA/MDR),
--       Contributo INPS, contatto info@ecura.it. NESSUNA detrazione 19%, spesa sanitaria, art. 15 TUIR, dispositivo medico, BD/RDM.
--  * Ogni modifica e' registrata in claim_blocks_revisions (tipo 'modifica', autore 'sistema/migrazione-0039'), ripristinabile dal pannello.

INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, replace(replace(versione_transitoria, '<small>Tutti gli importi sono IVA esclusa</small>', '<small>Tutti gli importi sono al netto dell''IVA 22% o 4% (per disabili 100% con legge 104)</small>'), '                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">', '                                <div class="row mt-3">
                                    <div class="col-md-10 mx-auto">
                                        <div class="p-3 rounded" style="background:rgba(6,141,134,0.10);border:1px solid rgba(6,141,134,0.3);font-size:.88rem;">
                                            <p class="mb-2"><strong>💡 Agevolazioni fiscali disponibili</strong></p>
                                            <ul class="mb-2" style="padding-left:1.2rem">
                                                <li><strong>IVA ridotta al 4%</strong> — applicabile agli acquirenti con disabilità riconosciuta ai sensi della legge 104, ai sensi della Tabella A, Parte II, del DPR 633/72.</li>
                                                <li><strong>Contributo INPS</strong> — per disabili 100% con riconoscimento Legge 104, ISEE sotto soglia e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità dei fondi.</li>
                                            </ul>
                                            <p class="mb-0" style="font-size:.82rem;color:rgba(255,255,255,.82);">Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: <!--email_off--><a class="ecura-email" style="color:#05B1A8;text-decoration:underline;text-underline-offset:2px" data-e="info@ecura.it" href="mailto:info@ecura.it" aria-label="Scrivi a info@ecura.it per informazioni sulle agevolazioni fiscali">info@ecura.it</a><!--/email_off--></p>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">'),
       'sistema/migrazione-0039', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'EC-03 TRANSITORIA (regola aggiornata dal titolare): riga IVA in forma completa ''al netto dell''IVA 22% o 4% (per disabili 100% con legge 104)'' e box ''Agevolazioni fiscali disponibili'' ridimensionato (IVA 4% senza riferimenti a dispositivo medico, Contributo INPS, contatto). Vietati: detrazione 19%, spesa sanitaria, TUIR, dispositivo medico, Classe IIA, MDR, BD/RDM. ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-03' AND instr(versione_transitoria, '<small>Tutti gli importi sono IVA esclusa</small>') > 0 AND instr(versione_transitoria, '                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">') > 0 AND instr(versione_transitoria, 'Agevolazioni fiscali disponibili') = 0
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-03' AND r.autore = 'sistema/migrazione-0039');

UPDATE claim_blocks
SET versione_transitoria = replace(replace(versione_transitoria, '<small>Tutti gli importi sono IVA esclusa</small>', '<small>Tutti gli importi sono al netto dell''IVA 22% o 4% (per disabili 100% con legge 104)</small>'), '                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">', '                                <div class="row mt-3">
                                    <div class="col-md-10 mx-auto">
                                        <div class="p-3 rounded" style="background:rgba(6,141,134,0.10);border:1px solid rgba(6,141,134,0.3);font-size:.88rem;">
                                            <p class="mb-2"><strong>💡 Agevolazioni fiscali disponibili</strong></p>
                                            <ul class="mb-2" style="padding-left:1.2rem">
                                                <li><strong>IVA ridotta al 4%</strong> — applicabile agli acquirenti con disabilità riconosciuta ai sensi della legge 104, ai sensi della Tabella A, Parte II, del DPR 633/72.</li>
                                                <li><strong>Contributo INPS</strong> — per disabili 100% con riconoscimento Legge 104, ISEE sotto soglia e verbale di disabilità grave. Il contributo è soggetto ad approvazione INPS e disponibilità dei fondi.</li>
                                            </ul>
                                            <p class="mb-0" style="font-size:.82rem;color:rgba(255,255,255,.82);">Per informazioni sulle agevolazioni applicabili alla tua situazione, contattaci: <!--email_off--><a class="ecura-email" style="color:#05B1A8;text-decoration:underline;text-underline-offset:2px" data-e="info@ecura.it" href="mailto:info@ecura.it" aria-label="Scrivi a info@ecura.it per informazioni sulle agevolazioni fiscali">info@ecura.it</a><!--/email_off--></p>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">'),
    updated_by = 'sistema/migrazione-0039', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'EC-03 TRANSITORIA (regola aggiornata dal titolare): riga IVA in forma completa ''al netto dell''IVA 22% o 4% (per disabili 100% con legge 104)'' e box ''Agevolazioni fiscali disponibili'' ridimensionato (IVA 4% senza riferimenti a dispositivo medico, Contributo INPS, contatto). Vietati: detrazione 19%, spesa sanitaria, TUIR, dispositivo medico, Classe IIA, MDR, BD/RDM. ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, '<small>Tutti gli importi sono IVA esclusa</small>') > 0 AND instr(versione_transitoria, '                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">') > 0 AND instr(versione_transitoria, 'Agevolazioni fiscali disponibili') = 0;
