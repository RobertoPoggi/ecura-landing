-- Migration 0038: ripristino grafica della sezione prezzi (EC-03) in TRANSITORIA + pulizia riga interna EC-05.
--
-- GARANZIE
--  * Solo la colonna versione_transitoria. versione_originale / versione_autorizzata / stato_replicato* NON vengono mai letti ne' scritti.
--  * EC-03: il testo TRANSITORIA oggi e' testo semplice (il render lo impila in <p>: grafica persa). Lo si sostituisce con l'HTML del template
--    prezzi gia' graficato (render: testo con tag = inserito invariato), usando i testi puliti gia' approvati e serviti.
--    Senza box agevolazioni, senza IVA 4%/detrazioni, senza dispositivo medico / Classe IIA / MDR / BD-RDM. Resta "Tutti gli importi sono IVA esclusa".
--  * Condizione di sicurezza: si applica SOLO se il testo attuale non contiene tag HTML (se un admin ha gia' scritto HTML, nulla cambia) e
--    contiene ancora i marcatori dei testi puliti. Idempotente: alla seconda esecuzione non fa nulla.
--  * Ogni modifica e' registrata in claim_blocks_revisions (tipo 'modifica', autore 'sistema/migrazione-0038') con testo precedente e nuovo: ripristinabile dal pannello.

-- EC-03: revisione (contiene il nuovo testo, unica copia) ...
INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, '
    <!-- Badge garanzia soddisfatti -->
    <div class="text-center py-3" style="background:#f0fdf4;border-bottom:1px solid #bbf7d0">
      <span style="font-size:1rem;color:#166534;font-weight:600">🛡️ Garanzia 30 giorni soddisfatti o rimborsati &nbsp;·&nbsp; 🔒 Nessun costo di attivazione &nbsp;·&nbsp; 📦 Bracciale incluso nel piano</span>
    </div>
    <div class="lightGreyBg">

        <div class="">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12 blackPanel py-5">
                        <div class="row">
                            <div class="col-md-1"></div>
                            <div class="col-md-7">
                                <h2 class="h1 text-white mt-4">Scegli il piano di teleassistenza per i tuoi cari</h2>
                            </div>
                            <div class="col-md-4 text-center">
                                <picture>
                                    <source srcset="img/logo-ecura-trasp-w.webp" type="image/webp">
                                    <img src="img/logo-ecura-trasp-w.png" class="img-fluid" width="250" height="108" alt="eCura — sicuri, vicini, ovunque" loading="lazy">
                                </picture>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-1"></div>
                            <div class="col-md-10">
                                <div class="row">
                                    <!-- FAMILY -->
                                    <div class="col-md-4 p-4">
                                        <div class="card h-100" data-aos="fade-up" data-aos-easing="ease-out-cubic" data-aos-duration="600" data-aos-delay="0">
                                            <div class="p-4">
                                                <div class="promotitle mb-3">Il più economico</div>
                                                <h3 class="text-white text-center h2">eCura Family</h3>
                                                <p class="text-center">Bracciale. Protezione essenziale per anziani e familiari.</p>
                                            </div>
                                            <div class="plan plan-check p-3">
                                                <div class="d-flex justify-content-center">
                                                    <ul class="checked">
                                                        <li>Pulsante SOS geolocalizzato</li>
                                                        <li>Rilevamento cadute automatico AI</li>
                                                        <li>GPS localizzazione tempo reale</li>
                                                        <li>Comunicazione vocale diretta</li>
                                                        <li>App per familiari e caregiver</li>
                                                        <li>Resistente all''acqua (grado di protezione IP67)</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="plan py-3 text-center">
                                                <h4 class="text-white h5">Piano BASE</h4>
                                                <strong class="activeColor">€390/anno</strong>
                                                <small> (Rinnovo €200)</small>
                                            </div>
                                            <div class="plan bgevidence py-3 text-center">
                                                <h4 class="text-white h5">Piano AVANZATO</h4>
                                                <strong class="activeColor">€690/anno</strong>
                                                <small> (Rinnovo €500)</small>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- PROFESSIONAL -->
                                    <div class="col-md-4 p-4">
                                        <div class="card h-100 active" data-aos="fade-up" data-aos-easing="ease-out-cubic" data-aos-duration="600" data-aos-delay="300">
                                            <div class="p-4">
                                                <div class="promotitle mb-3">Il più scelto</div>
                                                <h3 class="text-white text-center h2">eCura Professional</h3>
                                                <p class="text-center">Bracciale con AI avanzata</p>
                                            </div>
                                            <div class="plan plan-check p-3">
                                                <div class="d-flex justify-content-center">
                                                    <div>
                                                        <ul class="checked">
                                                            <li>AI avanzata (14.000 cadute analizzate)</li>
                                                            <li>GPS multi-tech indoor/outdoor</li>
                                                            <li>Monitoraggio frequenza cardiaca</li>
                                                            <li>Ossimetria SpO2</li>
                                                            <li>Promemoria farmaci vocali</li>
                                                            <li>Geofencing avanzato</li>
                                                            <li><strong class="activeColor">+ Tutte le funzioni Family</strong></li>
                                                        </ul>
                                                        <div class="d-flex justify-content-center"><span class="tag">AI avanzata</span></div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="plan py-3 text-center">
                                                <h4 class="text-white h5">Piano BASE</h4>
                                                <strong class="activeColor">€480/anno</strong>
                                                <small> (Rinnovo €240)</small>
                                            </div>
                                            <div class="plan py-3 text-center">
                                                <h4 class="text-white h5">Piano AVANZATO</h4>
                                                <strong class="activeColor">€840/anno</strong>
                                                <small> (Rinnovo €600)</small>
                                                <div class="d-flex justify-content-center mt-3"><span class="tag">Il più popolare</span></div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- PREMIUM -->
                                    <div class="col-md-4 p-4">
                                        <div class="card h-100" data-aos="fade-up" data-aos-easing="ease-out-cubic" data-aos-duration="600" data-aos-delay="300">
                                            <div class="p-4">
                                                <div class="promotitle mb-3">Top di gamma</div>
                                                <h3 class="text-white text-center h2">eCura Premium</h3>
                                                <p class="text-center">Orologio - Il massimo della cura e della tecnologia.</p>
                                            </div>
                                            <div class="plan plan-check p-3">
                                                <div class="d-flex justify-content-center">
                                                    <div>
                                                        <ul class="checked">
                                                            <li>Saturazione ossigeno SpO2 continua</li>
                                                            <li>Analisi del sonno</li>
                                                            <li>AI predittiva prevenzione rischi</li>
                                                            <li>Monitoraggio avanzato del benessere</li>
                                                            <li>Dashboard professionale</li>
                                                            <li>Alert intelligenti personalizzati</li>
                                                            <li><strong class="activeColor">+ Tutte le funzioni Pro</strong></li>
                                                        </ul>
                                                        <div class="d-flex justify-content-center"><span class="tag">AI predittiva</span></div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="plan py-3 text-center">
                                                <h4 class="text-white h5">Piano BASE</h4>
                                                <strong class="activeColor">€590/anno</strong>
                                                <small> (Rinnovo €300)</small>
                                            </div>
                                            <div class="plan py-3 text-center">
                                                <h4 class="text-white h5">Piano AVANZATO</h4>
                                                <strong class="activeColor">€990/anno</strong>
                                                <small> (Rinnovo €750)</small>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <div class="row">
                                    <div class="col-md-12 text-center">
                                        <small>Tutti gli importi sono IVA esclusa</small>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-12 d-flex justify-content-center">
                                        <div class="theanswer mb-5 mt-5">
                                            <strong>Costa 10-40 volte in meno</strong> rispetto ai servizi 
                                            tradizionali di badante, casa di riposo o RSA.
                                        </div>  
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-1"></div>
                        </div>
                </div>
                </div>
            </div>
        </div>

        <!-- ══════════════════════════════════════════════════════
             FAQ — H2 + accordion con domande reali degli utenti
             (ottimizzate per People Also Ask e FAQPage schema) ══ -->
        <div class="row pb-5" id="faq">
            <div class="col-12">
                <h2 class="h1 mt-3">Domande frequenti sul bracciale eCura</h2>
                <p class="lead text-muted">Tutto quello che devi sapere sul bracciale eCura e la teleassistenza anziani</p>
                <div class="accordion py-5 faq-2col" id="faqAccordion">
                  <div class="faq-col" id="faqCol1">
                    <!-- FAQ 1 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="false" aria-controls="faq1">
                                Cos''è la teleassistenza per anziani e come funziona?
                            </button>
                        </h3>
                        <div id="faq1" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                La teleassistenza per anziani è un servizio che collega l''anziano a una Centrale Operativa attiva 24 ore su 24 tramite un dispositivo indossabile. Se l''anziano preme il pulsante SOS, o se il rilevamento cadute automatico segnala una caduta, la Centrale Operativa H24 (piani AVANZATO) lo chiama, avvisa i familiari con la posizione GPS e, se necessario, allerta i soccorsi. Con eCura il servizio si avvale di un bracciale con tecnologia testata, sicura e discreta. Guida completa: <a href="https://www.ecura.it/blog/teleassistenza-anziani-come-funziona-costi/">www.ecura.it/blog/teleassistenza-anziani-come-funziona-costi/</a>
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 2 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" aria-expanded="false" aria-controls="faq2">
                                Come funziona un bracciale cadute per anziani?
                            </button>
                        </h3>
                        <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                Un bracciale cadute usa sensori di movimento e un algoritmo AI per distinguere una caduta da un gesto normale. Se rileva una caduta emette un allarme vocale: se l''anziano non risponde entro 30 secondi viene allertata la Centrale Operativa H24, con le coordinate GPS. Funziona anche se l''anziano è privo di sensi e non richiede lo smartphone. Approfondimento: <a href="https://www.ecura.it/blog/guida-bracciale-cadute-anziani-2026/">www.ecura.it/blog/guida-bracciale-cadute-anziani-2026/</a>
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 3 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" aria-expanded="false" aria-controls="faq3">
                                Il bracciale eCura è difficile da usare per un anziano?
                            </button>
                        </h3>
                        <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                No. Il bracciale eCura è stato progettato specificamente per anziani non abituati alla tecnologia: ha un display intuitivo, un solo pulsante per attivare l''SOS e una ricarica magnetica semplicissima. Nessuna password, nessun menu complicato.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 4 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4" aria-expanded="false" aria-controls="faq4">
                                Il bracciale eCura richiede lo smartphone?
                            </button>
                        </h3>
                        <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                No. Il dispositivo funziona autonomamente grazie alla SIM 2G/4G integrata: l''anziano non ha bisogno di smartphone. I familiari e caregiver possono però usare l''app eCura per ricevere notifiche, vedere la posizione GPS e monitorare i parametri vitali.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 5 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5" aria-expanded="false" aria-controls="faq5">
                                Cosa succede se l''anziano cade e perde conoscenza?
                            </button>
                        </h3>
                        <div id="faq5" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                Il bracciale rileva automaticamente la caduta entro 3-5 secondi grazie all''AI allenata su 14.000 cadute reali. Invia subito un allarme SOS alla famiglia e alla Centrale Operativa H24, che chiama l''anziano e, se non risponde, coordina immediatamente i soccorsi del 118. Nessun intervento manuale richiesto.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 6 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq6" aria-expanded="false" aria-controls="faq6">
                                Il bracciale eCura è resistente all''acqua?
                            </button>
                        </h3>
                        <div id="faq6" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                Sì. Il bracciale eCura è resistente all''acqua (grado di protezione IP67): può essere indossato sotto la doccia, in bagno e sotto la pioggia. È fondamentale perché la maggior parte delle cadute degli anziani avviene proprio in bagno.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 7 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq7" aria-expanded="false" aria-controls="faq7">
                                La posizione GPS è precisa anche dentro casa?
                            </button>
                        </h3>
                        <div id="faq7" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                Sì. eCura usa tecnologia GPS + Wi-Fi beacon + BLE per una localizzazione precisa sia indoor che outdoor. Il sistema sa sempre dove si trova l''anziano, anche nell''appartamento.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 9 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq9" aria-expanded="false" aria-controls="faq9">
                                Qual è la differenza tra eCura Family, Professional e Premium?
                            </button>
                        </h3>
                        <div id="faq9" class="accordion-collapse collapse" data-bs-parent="#faqCol1">
                            <div class="accordion-body">
                                Sono tre servizi, ciascuno disponibile in Piano BASE e Piano AVANZATO. eCura Family (BASE €390/anno, AVANZATO €690/anno): SOS geolocalizzato, rilevamento cadute AI, GPS e app familiari. eCura Professional (BASE €480/anno, AVANZATO €840/anno): aggiunge AI avanzata su 14.000 cadute, monitoraggio cardiaco, ossimetria SpO2 e promemoria farmaci vocali. eCura Premium (BASE €590/anno, AVANZATO €990/anno): aggiunge SpO2 continuo, analisi del sonno, AI predittiva.
                            </div>
                        </div>
                    </div>
                  </div>
                  <div class="faq-col" id="faqCol2">
                    <!-- FAQ 10 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq10" aria-expanded="false" aria-controls="faq10">
                                Quanto costa eCura rispetto a una badante o a una casa di riposo?
                            </button>
                        </h3>
                        <div id="faq10" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                Una badante full-time costa mediamente €15.000–€25.000/anno; una RSA oltre €30.000/anno. eCura parte da soli €390/anno, ovvero 10-40 volte in meno, garantendo sicurezza e monitoraggio H24 e preservando l''autonomia dell''anziano nella propria casa.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 11 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq11" aria-expanded="false" aria-controls="faq11">
                                Quanto costa il bracciale eCura? Ci sono piani diversi?
                            </button>
                        </h3>
                        <div id="faq11" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                eCura è disponibile in 6 piani annuali: <strong>Family BASE €390/anno</strong> (rilevamento cadute AI, GPS, SOS), <strong>Family AVANZATO €690/anno</strong> (aggiunge Centrale Operativa H24), <strong>Professional BASE €480/anno</strong> (aggiunge SpO2 e monitoraggio cardiaco), <strong>Professional AVANZATO €840/anno</strong>, <strong>Premium BASE €590/anno</strong> (aggiunge analisi del sonno e AI predittiva), <strong>Premium AVANZATO €990/anno</strong>. Tutti i piani includono il bracciale. Non ci sono costi aggiuntivi di attivazione o canone SIM.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 12 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq12" aria-expanded="false" aria-controls="faq12">
                                Il bracciale eCura funziona all''estero in vacanza?
                            </button>
                        </h3>
                        <div id="faq12" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                Il bracciale eCura funziona in Italia con SIM integrata in roaming EU per i paesi europei. Per lunghi soggiorni all''estero è consigliabile verificare la copertura dati con il servizio clienti. Il GPS funziona globalmente tramite satellite indipendentemente dalla rete.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 13 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq13" aria-expanded="false" aria-controls="faq13">
                                Cosa fare se l''anziano non vuole indossare il bracciale?
                            </button>
                        </h3>
                        <div id="faq13" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                È un problema comune. Strategie efficaci: presentarlo come un orologio qualunque, senza insistere su termini tecnici; coinvolgere il medico curante che ne spieghi l''importanza; scegliere il cinturino più comodo (silicone o milanese); far notare all''anziano che protegge la sua autonomia evitando l''intervento della badante. eCura offre 30 giorni di prova con rimborso completo se non soddisfatti.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 14 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq14" aria-expanded="false" aria-controls="faq14">
                                Quanto tempo dura la batteria del bracciale eCura?
                            </button>
                        </h3>
                        <div id="faq14" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                Sul dispositivo del servizio eCura Premium la durata della batteria dichiarata è di 3 giorni. Si ricarica in circa 2 ore tramite base di ricarica magnetica. L''app avvisa i familiari quando la batteria scende sotto il 20%, così possono ricordare all''anziano di ricaricarlo.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 18 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq18" aria-expanded="false" aria-controls="faq18">
                                Come funziona il bracciale eCura in caso di caduta?
                            </button>
                        </h3>
                        <div id="faq18" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                Quando il bracciale eCura rileva una caduta (tramite AI su 14.000 eventi reali), emette un allarme vocale. Se l''anziano non risponde entro 30 secondi, la Centrale Operativa H24 viene allertata automaticamente con le coordinate GPS. L''operatore chiama l''anziano al bracciale; se non risponde, contatta i familiari e se necessario allerta il 118. Tutto automaticamente, senza che l''anziano debba premere nulla.
                            </div>
                        </div>
                    </div>
                    <!-- FAQ 19 -->
                    <div class="accordion-item">
                        <h3 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq19" aria-expanded="false" aria-controls="faq19">
                                eCura è adatto per italiani all''estero che vogliono monitorare i genitori in Italia?
                            </button>
                        </h3>
                        <div id="faq19" class="accordion-collapse collapse" data-bs-parent="#faqCol2">
                            <div class="accordion-body">
                                Sì. eCura è la soluzione ideale per caregiver a distanza (italiani in UK, Germania, Svizzera, Francia, Spagna). L''app funziona ovunque nel mondo: GPS real-time del genitore in Italia, notifiche caduta automatica, chiamata diretta al bracciale. La Centrale H24 interviene fisicamente in Italia anche se il figlio è irraggiungibile. Il bracciale usa una SIM integrata con connettività 2G/4G (roaming europeo per i paesi UE). Piano Family AVANZATO da €57,50/mese.
                            </div>
                        </div>
                    </div>
                  </div>
                </div>
            </div>
        </div>

    </div>
',
       'sistema/migrazione-0038', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'EC-03 TRANSITORIA: ripristino della grafica (HTML del template prezzi: card a 3 colonne, badge, icone, nota IVA esclusa) con i soli testi puliti gia'' serviti. Nessun claim. ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-03' AND instr(versione_transitoria, '<') = 0 AND instr(versione_transitoria, 'Scegli il piano di teleassistenza per i tuoi cari') > 0 AND instr(versione_transitoria, 'grado di protezione IP67') > 0
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-03' AND r.autore = 'sistema/migrazione-0038');

-- ... e applicazione del testo della revisione appena scritta.
UPDATE claim_blocks
SET versione_transitoria = (SELECT r.testo_nuovo FROM claim_blocks_revisions r WHERE r.block_id = 'EC-03' AND r.autore = 'sistema/migrazione-0038' ORDER BY r.id DESC LIMIT 1),
    updated_by = 'sistema/migrazione-0038', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'EC-03 TRANSITORIA: ripristino della grafica (HTML del template prezzi: card a 3 colonne, badge, icone, nota IVA esclusa) con i soli testi puliti gia'' serviti. Nessun claim. ORIGINALE non toccato.'
WHERE block_id = 'EC-03' AND instr(versione_transitoria, '<') = 0 AND instr(versione_transitoria, 'Scegli il piano di teleassistenza per i tuoi cari') > 0 AND instr(versione_transitoria, 'grado di protezione IP67') > 0
  AND EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-03' AND r.autore = 'sistema/migrazione-0038');

-- EC-05: riga interna del testimonial (frase intera, corrispondenza esatta)
INSERT INTO claim_blocks_revisions (block_id, campo, testo_precedente, testo_nuovo, autore, creato_at, motivo, tipo, ripristina_revisione_id)
SELECT block_id, 'versione_transitoria', versione_transitoria, replace(versione_transitoria, 'Testimonial in home con valutazione a stelle del dispositivo:
', ''),
       'sistema/migrazione-0038', strftime('%Y-%m-%dT%H:%M:%fZ','now'), 'EC-05 TRANSITORIA: rimossa la riga interna ''Testimonial in home con valutazione a stelle del dispositivo:''. ORIGINALE non toccato.', 'modifica', NULL
FROM claim_blocks
WHERE block_id = 'EC-05' AND instr(versione_transitoria, 'Testimonial in home con valutazione a stelle del dispositivo:
') > 0
  AND NOT EXISTS (SELECT 1 FROM claim_blocks_revisions r WHERE r.block_id = 'EC-05' AND r.autore = 'sistema/migrazione-0038');

UPDATE claim_blocks
SET versione_transitoria = replace(versione_transitoria, 'Testimonial in home con valutazione a stelle del dispositivo:
', ''),
    updated_by = 'sistema/migrazione-0038', updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), motivo = 'EC-05 TRANSITORIA: rimossa la riga interna ''Testimonial in home con valutazione a stelle del dispositivo:''. ORIGINALE non toccato.'
WHERE block_id = 'EC-05' AND instr(versione_transitoria, 'Testimonial in home con valutazione a stelle del dispositivo:
') > 0;
