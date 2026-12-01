-- Migration 0036: Gruppo E - corpi degli articoli del blog senza claim (dispositivo medico, Classe IIA, MDR, BD/RDM, detraibilita').
-- Decisioni del titolare del 01/12/2026: lista frase-per-frase approvata; come-scegliere-servizio-teleassistenza riscritto in modo neutro
-- (criterio n.1 = qualita' e affidabilita' dichiarate dal produttore); il "19%" statistico di prevenzione-10-consigli e gps-indoor resta com'e'.
-- Solo sostituzioni a corrispondenza esatta (replace + instr), idempotenti: se il testo e' gia' cambiato, la riga non cambia.
-- Le stringhe sono state prese dall'HTML pubblicato (D1 di produzione), non dal D1 locale. Per le stringhe con apici/virgolette
-- si prevedono anche le varianti con entita' HTML (&quot; &#39;) fuori dai tag.
-- Varianti NON ancora approvate (checklist, domanda FAQ, "sette domande chiave", paragrafo rilevamento, clinico, IVA 4% eCura, ...) NON incluse.


-- ===== come-scegliere-servizio-teleassistenza =====
-- 1a intro: categorie
UPDATE blog_articles SET content = replace(content, 'bracciali certificati come <strong>dispositivi medici</strong>, dispositivi di <strong>telesoccorso</strong> indossabili non certificati,', 'bracciali di teleassistenza con <strong>centrale operativa</strong>, dispositivi di <strong>telesoccorso</strong> indossabili base,')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'bracciali certificati come <strong>dispositivi medici</strong>, dispositivi di <strong>telesoccorso</strong> indossabili non certificati,') > 0;
-- 1b intro: bracciale eCura
UPDATE blog_articles SET content = replace(content, '(incluso il bracciale di cui si avvale il servizio eCura)', '(incluso il bracciale del servizio eCura)')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '(incluso il bracciale di cui si avvale il servizio eCura)') > 0;
-- 2 risposta rapida
UPDATE blog_articles SET content = replace(content, '(1) certificazione da <strong>dispositivo medico</strong> (classe IIa, Regolamento MDR, iscrizione nel repertorio del Ministero della Salute)', '(1) <strong>qualità e affidabilità dichiarate dal produttore</strong> (documentazione del produttore, standard di qualità europei, garanzia e assistenza)')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '(1) certificazione da <strong>dispositivo medico</strong> (classe IIa, Regolamento MDR, iscrizione nel repertorio del Ministero della Salute)') > 0;
-- 3 H3 criterio 1
UPDATE blog_articles SET content = replace(content, '<h3>1. La certificazione da dispositivo medico: il filtro che precede tutto</h3>', '<h3>1. Qualità e affidabilità dichiarate dal produttore: il filtro che precede tutto</h3>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<h3>1. La certificazione da dispositivo medico: il filtro che precede tutto</h3>') > 0;
-- 4a elenco categorie: titolo
UPDATE blog_articles SET content = replace(content, 'Bracciali di teleassistenza certificati come dispositivo medico</strong>', 'Bracciali di teleassistenza con centrale operativa</strong>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Bracciali di teleassistenza certificati come dispositivo medico</strong>') > 0;
-- 4b elenco categorie: testo
UPDATE blog_articles SET content = replace(content, 'certificati ai sensi del Regolamento MDR 2017/745 (classe IIa) e iscritti nel repertorio del Ministero della Salute. Combinano telesoccorso, monitoraggio clinico e localizzazione', 'conformi agli standard di qualità e sicurezza europei. Combinano telesoccorso, monitoraggio e localizzazione')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'certificati ai sensi del Regolamento MDR 2017/745 (classe IIa) e iscritti nel repertorio del Ministero della Salute. Combinano telesoccorso, monitoraggio clinico e localizzazione') > 0;
-- 5 sotto la tabella
UPDATE blog_articles SET content = replace(content, 'Per la riga "certificazione" vale la regola della <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">banca dati dispositivi medici del Ministero della Salute</a>: se un prodotto non compare, non è un dispositivo medico, per quanto lo dica la pubblicità.', 'Per la riga "standard di qualità" chiedete sempre al fornitore la documentazione tecnica del prodotto: una dichiarazione commerciale, da sola, non basta.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Per la riga "certificazione" vale la regola della <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">banca dati dispositivi medici del Ministero della Salute</a>: se un prodotto non compare, non è un dispositivo medico, per quanto lo dica la pubblicità.') > 0;
UPDATE blog_articles SET content = replace(content, 'Per la riga &quot;certificazione&quot; vale la regola della <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">banca dati dispositivi medici del Ministero della Salute</a>: se un prodotto non compare, non è un dispositivo medico, per quanto lo dica la pubblicità.', 'Per la riga "standard di qualità" chiedete sempre al fornitore la documentazione tecnica del prodotto: una dichiarazione commerciale, da sola, non basta.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Per la riga &quot;certificazione&quot; vale la regola della <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">banca dati dispositivi medici del Ministero della Salute</a>: se un prodotto non compare, non è un dispositivo medico, per quanto lo dica la pubblicità.') > 0;
-- 6 intestazioni tabella
UPDATE blog_articles SET content = replace(content, 'Bracciale DM certificato (classe IIa)Telesoccorso indossabile (non DM)', 'Bracciale con centrale operativaTelesoccorso indossabile base')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Bracciale DM certificato (classe IIa)Telesoccorso indossabile (non DM)') > 0;
-- 7 riga tabella certificazione
UPDATE blog_articles SET content = replace(content, '<td data-row="2"><strong>Certificazione dispositivo medico</strong></td><td data-row="2">Sì, IIa MDR, iscritto RDM</td><td data-row="2">No</td><td data-row="2">In genere no</td><td data-row="2">Dipende: alcune piattaforme sono certificate classe IIa</td><td data-row="2">No</td></tr>', '<td data-row="2"><strong>Standard di qualità e sicurezza dichiarati</strong></td><td data-row="2">Sì, conforme agli standard europei</td><td data-row="2">Non sempre dichiarati</td><td data-row="2">Non sempre dichiarati</td><td data-row="2">Dipende dalla piattaforma</td><td data-row="2">Non sempre dichiarati</td></tr>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<td data-row="2"><strong>Certificazione dispositivo medico</strong></td><td data-row="2">Sì, IIa MDR, iscritto RDM</td><td data-row="2">No</td><td data-row="2">In genere no</td><td data-row="2">Dipende: alcune piattaforme sono certificate classe IIa</td><td data-row="2">No</td></tr>') > 0;
-- 8 paragrafo criterio
UPDATE blog_articles SET content = replace(content, 'Il criterio che separa le due famiglie di prodotti è la certificazione MDR. Un dispositivo medico di classe IIa ha superato una valutazione di conformità di un organismo notificato su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero. Per l''utente sono tre vantaggi concreti: le funzioni di rilevamento sono validate da un terzo indipendente; l''uso è disciplinato dalla normativa sui dispositivi medici; la spesa è in genere <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>. La verifica si fa in un minuto: <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">ricerca nella banca dati del Ministero</a> per nome del prodotto o del fabbricante. La <a href="/blog/dispositivo-medico-classe-iia-anziani/" rel="noopener noreferrer" target="_blank">guida alla classe IIA</a> spiega che cosa comporta la certificazione nella pratica.', 'Il criterio che separa le due famiglie di prodotti è la qualità dichiarata e verificabile delle funzioni. Un prodotto progettato secondo standard europei, con documentazione tecnica disponibile, offre tre vantaggi concreti: funzioni di rilevamento documentate; assistenza e gestione dei guasti definite; informazioni chiare su accuratezza e limiti. La verifica si fa in un minuto: chiedete scheda tecnica e condizioni di servizio al fornitore.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Il criterio che separa le due famiglie di prodotti è la certificazione MDR. Un dispositivo medico di classe IIa ha superato una valutazione di conformità di un organismo notificato su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero. Per l''utente sono tre vantaggi concreti: le funzioni di rilevamento sono validate da un terzo indipendente; l''uso è disciplinato dalla normativa sui dispositivi medici; la spesa è in genere <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>. La verifica si fa in un minuto: <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">ricerca nella banca dati del Ministero</a> per nome del prodotto o del fabbricante. La <a href="/blog/dispositivo-medico-classe-iia-anziani/" rel="noopener noreferrer" target="_blank">guida alla classe IIA</a> spiega che cosa comporta la certificazione nella pratica.') > 0;
UPDATE blog_articles SET content = replace(content, 'Il criterio che separa le due famiglie di prodotti è la certificazione MDR. Un dispositivo medico di classe IIa ha superato una valutazione di conformità di un organismo notificato su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero. Per l&#39;utente sono tre vantaggi concreti: le funzioni di rilevamento sono validate da un terzo indipendente; l&#39;uso è disciplinato dalla normativa sui dispositivi medici; la spesa è in genere <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>. La verifica si fa in un minuto: <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">ricerca nella banca dati del Ministero</a> per nome del prodotto o del fabbricante. La <a href="/blog/dispositivo-medico-classe-iia-anziani/" rel="noopener noreferrer" target="_blank">guida alla classe IIA</a> spiega che cosa comporta la certificazione nella pratica.', 'Il criterio che separa le due famiglie di prodotti è la qualità dichiarata e verificabile delle funzioni. Un prodotto progettato secondo standard europei, con documentazione tecnica disponibile, offre tre vantaggi concreti: funzioni di rilevamento documentate; assistenza e gestione dei guasti definite; informazioni chiare su accuratezza e limiti. La verifica si fa in un minuto: chiedete scheda tecnica e condizioni di servizio al fornitore.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Il criterio che separa le due famiglie di prodotti è la certificazione MDR. Un dispositivo medico di classe IIa ha superato una valutazione di conformità di un organismo notificato su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero. Per l&#39;utente sono tre vantaggi concreti: le funzioni di rilevamento sono validate da un terzo indipendente; l&#39;uso è disciplinato dalla normativa sui dispositivi medici; la spesa è in genere <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>. La verifica si fa in un minuto: <a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">ricerca nella banca dati del Ministero</a> per nome del prodotto o del fabbricante. La <a href="/blog/dispositivo-medico-classe-iia-anziani/" rel="noopener noreferrer" target="_blank">guida alla classe IIA</a> spiega che cosa comporta la certificazione nella pratica.') > 0;
-- 9a costi: bracciali
UPDATE blog_articles SET content = replace(content, 'i bracciali certificati hanno un canone annuo', 'i bracciali con centrale operativa hanno un canone annuo')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'i bracciali certificati hanno un canone annuo') > 0;
-- 9b costi: quadro fiscale
UPDATE blog_articles SET content = replace(content, 'Per il quadro fiscale (detrazione 19%, IVA 4% con disabilità, contributi 2026) c''è la', 'Per i contributi 2026 c''è la')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Per il quadro fiscale (detrazione 19%, IVA 4% con disabilità, contributi 2026) c''è la') > 0;
UPDATE blog_articles SET content = replace(content, 'Per il quadro fiscale (detrazione 19%, IVA 4% con disabilità, contributi 2026) c&#39;è la', 'Per i contributi 2026 c''è la')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Per il quadro fiscale (detrazione 19%, IVA 4% con disabilità, contributi 2026) c&#39;è la') > 0;
-- 10 errori comuni
UPDATE blog_articles SET content = replace(content, '<li><strong>Fidarsi della parola "detraibile"</strong> senza verificare la certificazione: la detrazione 19% come spesa sanitaria segue il dispositivo medico, non la categoria merceologica. La <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità</a> spiega come verificarlo e quali documenti servono.</li>', '<li><strong>Fidarsi di una promessa commerciale</strong> senza verificare la documentazione: chiedete sempre scheda tecnica, condizioni di servizio e costi totali per iscritto.</li>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<li><strong>Fidarsi della parola "detraibile"</strong> senza verificare la certificazione: la detrazione 19% come spesa sanitaria segue il dispositivo medico, non la categoria merceologica. La <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità</a> spiega come verificarlo e quali documenti servono.</li>') > 0;
UPDATE blog_articles SET content = replace(content, '<li><strong>Fidarsi della parola &quot;detraibile&quot;</strong> senza verificare la certificazione: la detrazione 19% come spesa sanitaria segue il dispositivo medico, non la categoria merceologica. La <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità</a> spiega come verificarlo e quali documenti servono.</li>', '<li><strong>Fidarsi di una promessa commerciale</strong> senza verificare la documentazione: chiedete sempre scheda tecnica, condizioni di servizio e costi totali per iscritto.</li>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<li><strong>Fidarsi della parola &quot;detraibile&quot;</strong> senza verificare la certificazione: la detrazione 19% come spesa sanitaria segue il dispositivo medico, non la categoria merceologica. La <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità</a> spiega come verificarlo e quali documenti servono.</li>') > 0;
-- 11 fonti: banca dati
UPDATE blog_articles SET content = replace(content, '<li><a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">Ministero della Salute — Banca dati dei dispositivi medici</a>: la verifica ufficiale dell''iscrizione nel repertorio.</li>', '')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<li><a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">Ministero della Salute — Banca dati dei dispositivi medici</a>: la verifica ufficiale dell''iscrizione nel repertorio.</li>') > 0;
UPDATE blog_articles SET content = replace(content, '<li><a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">Ministero della Salute — Banca dati dei dispositivi medici</a>: la verifica ufficiale dell&#39;iscrizione nel repertorio.</li>', '')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<li><a href="https://www.salute.gov.it/interrogazioneDispositivi/RicercaDispositiviServlet?action=ACTION_MASCHERA" rel="noopener noreferrer" target="_blank">Ministero della Salute — Banca dati dei dispositivi medici</a>: la verifica ufficiale dell&#39;iscrizione nel repertorio.</li>') > 0;
-- 12 FAQ risposta
UPDATE blog_articles SET content = replace(content, 'Un dispositivo medico certificato ai sensi del Regolamento MDR 2017/745 (classe IIa per i bracciali di teleassistenza) ha superato una valutazione di conformità su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero della Salute. Per l''utente significa tre vantaggi concreti: le funzioni di rilevamento sono validate da un organismo terzo, l''uso è disciplinato dalla normativa sui dispositivi medici, e la spesa è generalmente detraibile al 19% come spesa sanitaria. Un dispositivo generico (non certificato) può comunque funzionare, ma il rilevamento delle cadute e le misure non hanno una validazione dichiarata e verificabile.', 'Un prodotto progettato secondo standard europei di qualità e sicurezza, con documentazione tecnica disponibile, offre funzioni di rilevamento documentate, assistenza definita e informazioni chiare su accuratezza e limiti. Un prodotto generico può comunque funzionare, ma le prestazioni dichiarate sono meno verificabili.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Un dispositivo medico certificato ai sensi del Regolamento MDR 2017/745 (classe IIa per i bracciali di teleassistenza) ha superato una valutazione di conformità su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero della Salute. Per l''utente significa tre vantaggi concreti: le funzioni di rilevamento sono validate da un organismo terzo, l''uso è disciplinato dalla normativa sui dispositivi medici, e la spesa è generalmente detraibile al 19% come spesa sanitaria. Un dispositivo generico (non certificato) può comunque funzionare, ma il rilevamento delle cadute e le misure non hanno una validazione dichiarata e verificabile.') > 0;
UPDATE blog_articles SET content = replace(content, 'Un dispositivo medico certificato ai sensi del Regolamento MDR 2017/745 (classe IIa per i bracciali di teleassistenza) ha superato una valutazione di conformità su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero della Salute. Per l&#39;utente significa tre vantaggi concreti: le funzioni di rilevamento sono validate da un organismo terzo, l&#39;uso è disciplinato dalla normativa sui dispositivi medici, e la spesa è generalmente detraibile al 19% come spesa sanitaria. Un dispositivo generico (non certificato) può comunque funzionare, ma il rilevamento delle cadute e le misure non hanno una validazione dichiarata e verificabile.', 'Un prodotto progettato secondo standard europei di qualità e sicurezza, con documentazione tecnica disponibile, offre funzioni di rilevamento documentate, assistenza definita e informazioni chiare su accuratezza e limiti. Un prodotto generico può comunque funzionare, ma le prestazioni dichiarate sono meno verificabili.')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Un dispositivo medico certificato ai sensi del Regolamento MDR 2017/745 (classe IIa per i bracciali di teleassistenza) ha superato una valutazione di conformità su accuratezza e sicurezza delle funzioni dichiarate, ed è iscritto nel repertorio del Ministero della Salute. Per l&#39;utente significa tre vantaggi concreti: le funzioni di rilevamento sono validate da un organismo terzo, l&#39;uso è disciplinato dalla normativa sui dispositivi medici, e la spesa è generalmente detraibile al 19% come spesa sanitaria. Un dispositivo generico (non certificato) può comunque funzionare, ma il rilevamento delle cadute e le misure non hanno una validazione dichiarata e verificabile.') > 0;

-- ===== bonus-agevolazioni-anziani-2026 =====
-- 1 intro
UPDATE blog_articles SET content = replace(content, 'in arrivo, le detrazioni IRPEF per le spese di assistenza e l''<strong>IVA al 4%</strong>. In questa guida trovate chi ha diritto a cosa, requisiti, importi e come combinarle con la detraibilità della teleassistenza.', 'in arrivo e i contributi per le persone con disabilità. In questa guida trovate chi ha diritto a cosa, requisiti e importi.')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, 'in arrivo, le detrazioni IRPEF per le spese di assistenza e l''<strong>IVA al 4%</strong>. In questa guida trovate chi ha diritto a cosa, requisiti, importi e come combinarle con la detraibilità della teleassistenza.') > 0;
UPDATE blog_articles SET content = replace(content, 'in arrivo, le detrazioni IRPEF per le spese di assistenza e l&#39;<strong>IVA al 4%</strong>. In questa guida trovate chi ha diritto a cosa, requisiti, importi e come combinarle con la detraibilità della teleassistenza.', 'in arrivo e i contributi per le persone con disabilità. In questa guida trovate chi ha diritto a cosa, requisiti e importi.')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, 'in arrivo, le detrazioni IRPEF per le spese di assistenza e l&#39;<strong>IVA al 4%</strong>. In questa guida trovate chi ha diritto a cosa, requisiti, importi e come combinarle con la detraibilità della teleassistenza.') > 0;
-- 2 risposta rapida
UPDATE blog_articles SET content = replace(content, '; la detrazione IRPEF del 19% sulle spese sanitarie; l''IVA al 4% sui dispositivi medici certificati.', '; i contributi INPS per le persone con disabilità.')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '; la detrazione IRPEF del 19% sulle spese sanitarie; l''IVA al 4% sui dispositivi medici certificati.') > 0;
UPDATE blog_articles SET content = replace(content, '; la detrazione IRPEF del 19% sulle spese sanitarie; l&#39;IVA al 4% sui dispositivi medici certificati.', '; i contributi INPS per le persone con disabilità.')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '; la detrazione IRPEF del 19% sulle spese sanitarie; l&#39;IVA al 4% sui dispositivi medici certificati.') > 0;
-- 3 H2
UPDATE blog_articles SET content = replace(content, '<h2>Le agevolazioni già operative: detrazioni, IVA e contributi</h2>', '<h2>Le agevolazioni già operative: contributi e servizi</h2>')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<h2>Le agevolazioni già operative: detrazioni, IVA e contributi</h2>') > 0;
-- 4 li detrazione IRPEF
UPDATE blog_articles SET content = replace(content, '<li><strong>Detrazione IRPEF al 19%</strong>: le spese sanitarie, incluse quelle per dispositivi medici e servizi di assistenza specifici, sono detraibili dall''IRPEF lorda ai sensi dell''art. 15 del TUIR. Vedi la <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità al 19%</a> spiega documenti e modalità.</li>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<li><strong>Detrazione IRPEF al 19%</strong>: le spese sanitarie, incluse quelle per dispositivi medici e servizi di assistenza specifici, sono detraibili dall''IRPEF lorda ai sensi dell''art. 15 del TUIR. Vedi la <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità al 19%</a> spiega documenti e modalità.</li>') > 0;
UPDATE blog_articles SET content = replace(content, '<li><strong>Detrazione IRPEF al 19%</strong>: le spese sanitarie, incluse quelle per dispositivi medici e servizi di assistenza specifici, sono detraibili dall&#39;IRPEF lorda ai sensi dell&#39;art. 15 del TUIR. Vedi la <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità al 19%</a> spiega documenti e modalità.</li>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<li><strong>Detrazione IRPEF al 19%</strong>: le spese sanitarie, incluse quelle per dispositivi medici e servizi di assistenza specifici, sono detraibili dall&#39;IRPEF lorda ai sensi dell&#39;art. 15 del TUIR. Vedi la <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">guida alla detraibilità al 19%</a> spiega documenti e modalità.</li>') > 0;
-- 5 li IVA 4%
UPDATE blog_articles SET content = replace(content, '<li><strong>IVA al 4%</strong>: i dispositivi medici certificati beneficiano dell''aliquota agevolata (DPR 633/72, Tabella A, Parte II, n. 30), contro il 22% ordinario. Un risparmio del 18 punti percentuali direttamente sul prezzo.</li>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<li><strong>IVA al 4%</strong>: i dispositivi medici certificati beneficiano dell''aliquota agevolata (DPR 633/72, Tabella A, Parte II, n. 30), contro il 22% ordinario. Un risparmio del 18 punti percentuali direttamente sul prezzo.</li>') > 0;
UPDATE blog_articles SET content = replace(content, '<li><strong>IVA al 4%</strong>: i dispositivi medici certificati beneficiano dell&#39;aliquota agevolata (DPR 633/72, Tabella A, Parte II, n. 30), contro il 22% ordinario. Un risparmio del 18 punti percentuali direttamente sul prezzo.</li>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<li><strong>IVA al 4%</strong>: i dispositivi medici certificati beneficiano dell&#39;aliquota agevolata (DPR 633/72, Tabella A, Parte II, n. 30), contro il 22% ordinario. Un risparmio del 18 punti percentuali direttamente sul prezzo.</li>') > 0;
-- 6 li INPS: frase con link
UPDATE blog_articles SET content = replace(content, ' La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida a certificazioni e detrazioni</a> riassume i casi.', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, ' La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida a certificazioni e detrazioni</a> riassume i casi.') > 0;
-- 7a riga tabella IRPEF
UPDATE blog_articles SET content = replace(content, '<tr><td data-row="5">Detrazione IRPEF 19%</td><td data-row="5">Chi sostiene spese sanitarie (anche per familiari a carico)</td><td data-row="5">19% della spesa</td><td data-row="5">✅ Operativa</td></tr>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<tr><td data-row="5">Detrazione IRPEF 19%</td><td data-row="5">Chi sostiene spese sanitarie (anche per familiari a carico)</td><td data-row="5">19% della spesa</td><td data-row="5">✅ Operativa</td></tr>') > 0;
-- 7b riga tabella IVA 4%
UPDATE blog_articles SET content = replace(content, '<tr><td data-row="6">IVA 4% dispositivi medici</td><td data-row="6">Acquisto di dispositivi medici certificati</td><td data-row="6">-18 punti di IVA</td><td data-row="6">✅ Operativa</td></tr>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<tr><td data-row="6">IVA 4% dispositivi medici</td><td data-row="6">Acquisto di dispositivi medici certificati</td><td data-row="6">-18 punti di IVA</td><td data-row="6">✅ Operativa</td></tr>') > 0;
-- 8 fonti: guida detraibilità
UPDATE blog_articles SET content = replace(content, '<li>Guida interna — <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">Detraibilità 19%</a>.</li>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<li>Guida interna — <a href="/blog/bracciale-anziani-detraibile-19-percento/" rel="noopener noreferrer" target="_blank">Detraibilità 19%</a>.</li>') > 0;

-- ===== demenza-wandering-anziano-esce-di-casa =====
-- 1 CTA
UPDATE blog_articles SET content = replace(content, ' · Detraibile al 19%', '')
WHERE slug = 'demenza-wandering-anziano-esce-di-casa' AND instr(content, ' · Detraibile al 19%') > 0;
-- 2 piani detraibili
UPDATE blog_articles SET content = replace(content, ' Tutti i piani sono detraibili al 19% come spesa sanitaria.', '')
WHERE slug = 'demenza-wandering-anziano-esce-di-casa' AND instr(content, ' Tutti i piani sono detraibili al 19% come spesa sanitaria.') > 0;
-- 3 FAQ agevolazioni
UPDATE blog_articles SET content = replace(content, 'Sì: per disabilità riconosciute (es. Legge 104 al 100%) si applica l''IVA al 4% e possono essere richiesti contributi INPS. La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida ai dispositivi medici e detrazioni</a> spiega i requisiti.', 'Per disabilità riconosciute (es. Legge 104 al 100%) possono essere richiesti contributi INPS; per i requisiti conviene rivolgersi a INPS o a un patronato.')
WHERE slug = 'demenza-wandering-anziano-esce-di-casa' AND instr(content, 'Sì: per disabilità riconosciute (es. Legge 104 al 100%) si applica l''IVA al 4% e possono essere richiesti contributi INPS. La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida ai dispositivi medici e detrazioni</a> spiega i requisiti.') > 0;
UPDATE blog_articles SET content = replace(content, 'Sì: per disabilità riconosciute (es. Legge 104 al 100%) si applica l&#39;IVA al 4% e possono essere richiesti contributi INPS. La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida ai dispositivi medici e detrazioni</a> spiega i requisiti.', 'Per disabilità riconosciute (es. Legge 104 al 100%) possono essere richiesti contributi INPS; per i requisiti conviene rivolgersi a INPS o a un patronato.')
WHERE slug = 'demenza-wandering-anziano-esce-di-casa' AND instr(content, 'Sì: per disabilità riconosciute (es. Legge 104 al 100%) si applica l&#39;IVA al 4% e possono essere richiesti contributi INPS. La <a href="/guida-dispositivi-medici-teleassistenza/" rel="noopener noreferrer" target="_blank">guida ai dispositivi medici e detrazioni</a> spiega i requisiti.') > 0;

-- ===== analisi-report-servizio-premium =====
-- 1 sul costo
UPDATE blog_articles SET content = replace(content, 'il piano Premium parte da €590/anno ed è <a href="/blog/bonus-agevolazioni-anziani-2026/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>, compatibile con le altre agevolazioni 2026 (IVA 4% per i disabili, contributi INPS e misure del Decreto Anziani mappate nella guida a bonus e agevolazioni).', 'il piano Premium parte da €590/anno. Per le agevolazioni 2026 (contributi INPS e misure del Decreto Anziani) vedi la <a href="/blog/bonus-agevolazioni-anziani-2026/" rel="noopener noreferrer" target="_blank">guida a bonus e agevolazioni</a>.')
WHERE slug = 'analisi-report-servizio-premium' AND instr(content, 'il piano Premium parte da €590/anno ed è <a href="/blog/bonus-agevolazioni-anziani-2026/" rel="noopener noreferrer" target="_blank">detraibile al 19% come spesa sanitaria</a>, compatibile con le altre agevolazioni 2026 (IVA 4% per i disabili, contributi INPS e misure del Decreto Anziani mappate nella guida a bonus e agevolazioni).') > 0;
-- 2 CTA
UPDATE blog_articles SET content = replace(content, 'Dashboard clinica · 8 aree di analisi · Riepilogo AI · Report esportabili · Da €590/anno · Detraibile al 19%', 'Dashboard · 8 aree di analisi · Riepilogo AI · Report esportabili · Da €590/anno')
WHERE slug = 'analisi-report-servizio-premium' AND instr(content, 'Dashboard clinica · 8 aree di analisi · Riepilogo AI · Report esportabili · Da €590/anno · Detraibile al 19%') > 0;

-- ===== cadute-in-bagno-anziani-prevenzione =====
-- 1 bracciale eCura
UPDATE blog_articles SET content = replace(content, ' (dispositivo medico certificato Classe IIA)', '')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, ' (dispositivo medico certificato Classe IIA)') > 0;
-- 2 CTA (formula IP67)
UPDATE blog_articles SET content = replace(content, 'Certificazione IP67 · Rilevamento cadute automatico · Centrale H24 · Da €390/anno · Detraibile al 19%', 'Resistente all''acqua (grado di protezione IP67) · Rilevamento cadute automatico · Centrale H24 · Da €390/anno')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, 'Certificazione IP67 · Rilevamento cadute automatico · Centrale H24 · Da €390/anno · Detraibile al 19%') > 0;

-- ===== caregiver-distanza-genitori-anziani-estero =====
-- 1 detrazione
UPDATE blog_articles SET content = replace(content, ' Con detrazione IRPEF 19%: costo netto €46,58/mese.', '')
WHERE slug = 'caregiver-distanza-genitori-anziani-estero' AND instr(content, ' Con detrazione IRPEF 19%: costo netto €46,58/mese.') > 0;
-- 2 batteria
UPDATE blog_articles SET content = replace(content, 'Sul dispositivo medico del servizio eCura Premium la durata', 'Sul bracciale del servizio eCura Premium la durata')
WHERE slug = 'caregiver-distanza-genitori-anziani-estero' AND instr(content, 'Sul dispositivo medico del servizio eCura Premium la durata') > 0;

-- ===== ai-predittiva-sicurezza-anziani =====
-- 2 CTA parametri
UPDATE blog_articles SET content = replace(content, 'Parametri vitali certificati · Centrale H24', 'Parametri vitali · Centrale H24')
WHERE slug = 'ai-predittiva-sicurezza-anziani' AND instr(content, 'Parametri vitali certificati · Centrale H24') > 0;

-- ===== gps-anziani-indoor-come-funziona =====
-- 2 Wi-Fi
UPDATE blog_articles SET content = replace(content, 'Sul dispositivo medico del servizio eCura Premium la precisione Wi-Fi', 'Sul bracciale del servizio eCura Premium la precisione Wi-Fi')
WHERE slug = 'gps-anziani-indoor-come-funziona' AND instr(content, 'Sul dispositivo medico del servizio eCura Premium la precisione Wi-Fi') > 0;

-- ===== teleassistenza-anziani-come-funziona-costi =====
-- 1 batteria
UPDATE blog_articles SET content = replace(content, 'Sul dispositivo medico del servizio eCura Premium la durata', 'Sul bracciale del servizio eCura Premium la durata')
WHERE slug = 'teleassistenza-anziani-come-funziona-costi' AND instr(content, 'Sul dispositivo medico del servizio eCura Premium la durata') > 0;

-- ===== centrale-operativa-h24-teleassistenza =====
-- 1 sensore
UPDATE blog_articles SET content = replace(content, 'Il dispositivo medico è il sensore', 'Il bracciale è il sensore')
WHERE slug = 'centrale-operativa-h24-teleassistenza' AND instr(content, 'Il dispositivo medico è il sensore') > 0;

-- ===== come-scegliere-servizio-teleassistenza =====
-- V1 checklist
UPDATE blog_articles SET content = replace(content, '<li>Il dispositivo è <strong>certificato dispositivo medico</strong>? Classe? Iscrizione nel repertorio del Ministero della Salute?</li>', '<li>Il produttore dichiara <strong>standard di qualità e sicurezza europei</strong> e mette a disposizione scheda tecnica e documentazione?</li>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<li>Il dispositivo è <strong>certificato dispositivo medico</strong>? Classe? Iscrizione nel repertorio del Ministero della Salute?</li>') > 0;
-- V2 rilevamento cadute
UPDATE blog_articles SET content = replace(content, 'Un algoritmo certificato all''interno di un dispositivo medico è un dato verificabile', 'Un''accuratezza dichiarata dal produttore, con documentazione tecnica, è un dato verificabile')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Un algoritmo certificato all''interno di un dispositivo medico è un dato verificabile') > 0;
UPDATE blog_articles SET content = replace(content, 'Un algoritmo certificato all&#39;interno di un dispositivo medico è un dato verificabile', 'Un''accuratezza dichiarata dal produttore, con documentazione tecnica, è un dato verificabile')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Un algoritmo certificato all&#39;interno di un dispositivo medico è un dato verificabile') > 0;
-- V3 domanda FAQ
UPDATE blog_articles SET content = replace(content, 'Perché la certificazione da dispositivo medico conta nella scelta?', 'Perché la qualità dichiarata dal produttore conta nella scelta?')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Perché la certificazione da dispositivo medico conta nella scelta?') > 0;
-- V4 sette domande chiave
UPDATE blog_articles SET content = replace(content, '(1) il dispositivo è certificato dispositivo medico, con quale classe, ed è iscritto nel repertorio del Ministero della Salute?', '(1) il produttore dichiara qualità e affidabilità (documentazione tecnica, standard europei, garanzia e assistenza)?')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '(1) il dispositivo è certificato dispositivo medico, con quale classe, ed è iscritto nel repertorio del Ministero della Salute?') > 0;
-- V5a telesoccorso base
UPDATE blog_articles SET content = replace(content, '<strong>Telesoccorso indossabile non certificato</strong>', '<strong>Telesoccorso indossabile base</strong>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<strong>Telesoccorso indossabile non certificato</strong>') > 0;
-- V5b misurazioni
UPDATE blog_articles SET content = replace(content, 'e le misurazioni cliniche certificate di solito mancano', 'e le misurazioni di solito mancano')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'e le misurazioni cliniche certificate di solito mancano') > 0;
-- V5c costi FAQ
UPDATE blog_articles SET content = replace(content, 'Un bracciale di teleassistenza certificato con centrale H24', 'Un bracciale di teleassistenza con centrale operativa H24')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'Un bracciale di teleassistenza certificato con centrale H24') > 0;
-- V5d riga telemonitoraggio
UPDATE blog_articles SET content = replace(content, '<strong>Telemonitoraggio clinico</strong> (FC, SpO2, sonno)', '<strong>Telemonitoraggio</strong> (FC, SpO2, sonno)')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<strong>Telemonitoraggio clinico</strong> (FC, SpO2, sonno)') > 0;
-- V5e cella parziale
UPDATE blog_articles SET content = replace(content, '<td data-row="6">Parziale, non clinico</td>', '<td data-row="6">Parziale</td>')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, '<td data-row="6">Parziale, non clinico</td>') > 0;
-- V5f smartwatch
UPDATE blog_articles SET content = replace(content, 'è pensato per persone attive e non è validato clinicamente per anziani fragili', 'è pensato per persone attive e non per anziani fragili')
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND instr(content, 'è pensato per persone attive e non è validato clinicamente per anziani fragili') > 0;

-- ===== analisi-report-servizio-premium =====
-- V6a contesto
UPDATE blog_articles SET content = replace(content, '<strong>contesto clinico</strong>', '<strong>contesto</strong>')
WHERE slug = 'analisi-report-servizio-premium' AND instr(content, '<strong>contesto clinico</strong>') > 0;
-- V6b carta identita
UPDATE blog_articles SET content = replace(content, 'carta d''identità clinica', 'carta d''identità della salute')
WHERE slug = 'analisi-report-servizio-premium' AND instr(content, 'carta d''identità clinica') > 0;
UPDATE blog_articles SET content = replace(content, 'carta d&#39;identità clinica', 'carta d''identità della salute')
WHERE slug = 'analisi-report-servizio-premium' AND instr(content, 'carta d&#39;identità clinica') > 0;

-- ===== cadute-in-bagno-anziani-prevenzione =====
-- V7a IP67 bracciale sempre al polso
UPDATE blog_articles SET content = replace(content, ': certificato IP67, si può indossare', ': resistente all''acqua (grado di protezione IP67), si può indossare')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, ': certificato IP67, si può indossare') > 0;
-- V7b IP67 sotto la doccia
UPDATE blog_articles SET content = replace(content, 'grazie alla certificazione IP67:', 'perché è resistente all''acqua (grado di protezione IP67):')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, 'grazie alla certificazione IP67:') > 0;
-- V7c IP67 FAQ
UPDATE blog_articles SET content = replace(content, 'il bracciale è certificato IP67, quindi', 'il bracciale è resistente all''acqua (grado di protezione IP67), quindi')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, 'il bracciale è certificato IP67, quindi') > 0;
-- V7d IP67 rete di sicurezza
UPDATE blog_articles SET content = replace(content, 'un bracciale impermeabile IP67 con rilevamento cadute automatico', 'un bracciale resistente all''acqua (grado di protezione IP67) con rilevamento cadute automatico')
WHERE slug = 'cadute-in-bagno-anziani-prevenzione' AND instr(content, 'un bracciale impermeabile IP67 con rilevamento cadute automatico') > 0;

-- ===== teleassistenza-rsa-residenze-protette-centri-alzheimer =====
-- V7e IP67 RSA
UPDATE blog_articles SET content = replace(content, 'il dispositivo è certificato <strong>IP67</strong> e si indossa', 'il dispositivo è resistente all''acqua (<strong>grado di protezione IP67</strong>) e si indossa')
WHERE slug = 'teleassistenza-rsa-residenze-protette-centri-alzheimer' AND instr(content, 'il dispositivo è certificato <strong>IP67</strong> e si indossa') > 0;

-- ===== guida-bracciale-cadute-anziani-2026 =====
-- V7f IP67 guida
UPDATE blog_articles SET content = replace(content, 'Sì. I dispositivi eCura hanno certificazione IP67 (resistenza all''acqua fino a 1 metro per 30 minuti).', 'Sì. I dispositivi eCura sono resistenti all''acqua (grado di protezione IP67: fino a 1 metro per 30 minuti).')
WHERE slug = 'guida-bracciale-cadute-anziani-2026' AND instr(content, 'Sì. I dispositivi eCura hanno certificazione IP67 (resistenza all''acqua fino a 1 metro per 30 minuti).') > 0;
UPDATE blog_articles SET content = replace(content, 'Sì. I dispositivi eCura hanno certificazione IP67 (resistenza all&#39;acqua fino a 1 metro per 30 minuti).', 'Sì. I dispositivi eCura sono resistenti all''acqua (grado di protezione IP67: fino a 1 metro per 30 minuti).')
WHERE slug = 'guida-bracciale-cadute-anziani-2026' AND instr(content, 'Sì. I dispositivi eCura hanno certificazione IP67 (resistenza all&#39;acqua fino a 1 metro per 30 minuti).') > 0;

-- ===== bonus-agevolazioni-anziani-2026 =====
-- V8a didascalia immagine
UPDATE blog_articles SET content = replace(content, 'La spesa per la teleassistenza, per i disabili riconosciuti, con IVA al 4%. · ', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, 'La spesa per la teleassistenza, per i disabili riconosciuti, con IVA al 4%. · ') > 0;
-- V8b CTA titolo IVA 4%
UPDATE blog_articles SET content = replace(content, '<p>🛡️ eCura: IVA 4% per i disabili</p>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<p>🛡️ eCura: IVA 4% per i disabili</p>') > 0;
-- V8c email
UPDATE blog_articles SET content = replace(content, '(IVA ridotta, contributi)', '(contributi)')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '(IVA ridotta, contributi)') > 0;
-- V8d blockquote
UPDATE blog_articles SET content = replace(content, ' Le detrazioni fiscali, invece, sono già applicabili oggi: vedi sotto.', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, ' Le detrazioni fiscali, invece, sono già applicabili oggi: vedi sotto.') > 0;
-- V8e FAQ IVA 4% (domanda+risposta)
UPDATE blog_articles SET content = replace(content, '<p> Perché eCura ha l''IVA al 4%?</p><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell''aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<p> Perché eCura ha l''IVA al 4%?</p><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell''aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p>') > 0;
UPDATE blog_articles SET content = replace(content, '<p> Perché eCura ha l&#39;IVA al 4%?</p><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell&#39;aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<p> Perché eCura ha l&#39;IVA al 4%?</p><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell&#39;aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p>') > 0;
-- V8f paragrafo leve fiscali
UPDATE blog_articles SET content = replace(content, 'A differenza dei bonus in arrivo, queste tre leve fiscali sono già utilizzabili nella dichiarazione dei redditi e sugli acquisti:', 'A differenza dei bonus in arrivo, sono già operativi i contributi a carico dell''INPS, ad esempio per l''assunzione di colf e badanti:')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, 'A differenza dei bonus in arrivo, queste tre leve fiscali sono già utilizzabili nella dichiarazione dei redditi e sugli acquisti:') > 0;

-- ===== convincere-genitore-anziano-bracciale =====
-- V9a bracciale medico
UPDATE blog_articles SET content = replace(content, 'indossare un bracciale medico rende visibile', 'indossare un bracciale rende visibile')
WHERE slug = 'convincere-genitore-anziano-bracciale' AND instr(content, 'indossare un bracciale medico rende visibile') > 0;
-- V9b CTA
UPDATE blog_articles SET content = replace(content, 'Dispositivo certificato · GPS indoor/outdoor', 'GPS indoor/outdoor')
WHERE slug = 'convincere-genitore-anziano-bracciale' AND instr(content, 'Dispositivo certificato · GPS indoor/outdoor') > 0;

-- ===== polifarmacia-anziani-promemoria-farmaci =====
-- V9c CTA
UPDATE blog_articles SET content = replace(content, 'Parametri vitali certificati · Da €480/anno', 'Parametri vitali · Da €480/anno')
WHERE slug = 'polifarmacia-anziani-promemoria-farmaci' AND instr(content, 'Parametri vitali certificati · Da €480/anno') > 0;

-- ===== badante-vs-teleassistenza-costi-2026 =====
-- V9d piani
UPDATE blog_articles SET content = replace(content, '(orologio, AI predittiva, telemedicina)', '(orologio, AI predittiva)')
WHERE slug = 'badante-vs-teleassistenza-costi-2026' AND instr(content, '(orologio, AI predittiva, telemedicina)') > 0;
-- V9e monitoraggio
UPDATE blog_articles SET content = replace(content, 'con monitoraggio medico certificato', 'con monitoraggio')
WHERE slug = 'badante-vs-teleassistenza-costi-2026' AND instr(content, 'con monitoraggio medico certificato') > 0;

-- ===== teleassistenza-anziani-come-funziona-costi =====
-- V9f piani
UPDATE blog_articles SET content = replace(content, 'SpO2 continua, analisi sonno, AI predittiva, telemedicina', 'SpO2 continua, analisi sonno, AI predittiva')
WHERE slug = 'teleassistenza-anziani-come-funziona-costi' AND instr(content, 'SpO2 continua, analisi sonno, AI predittiva, telemedicina') > 0;
-- V8e (variante <details>): stessa FAQ se memorizzata come <details><summary>
UPDATE blog_articles SET content = replace(replace(content, '<details><summary>Perché eCura ha l''IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell''aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>' || char(10), ''), '<details><summary>Perché eCura ha l''IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell''aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<details><summary>Perché eCura ha l''IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell''aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>') > 0;
UPDATE blog_articles SET content = replace(replace(content, '<details><summary>Perché eCura ha l&#39;IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell&#39;aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>' || char(10), ''), '<details><summary>Perché eCura ha l&#39;IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell&#39;aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>', '')
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND instr(content, '<details><summary>Perché eCura ha l&#39;IVA al 4%?</summary><div><p>Perché è un dispositivo tecnologico per la TeleAssistenza: i dispositivi di questo tipo rientrano nell&#39;aliquota agevolata del 4% (DPR 633/72, Tabella A, Parte II, n. 30), invece del 22% ordinario.</p></div></details>') > 0;

-- ===== card correlate verso pagine ritirate (410) =====
UPDATE blog_articles SET related_1_slug = 'guida-bracciale-cadute-anziani-2026', related_1_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_1_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_1_tag = 'Guida'
WHERE slug = 'ai-predittiva-sicurezza-anziani' AND related_1_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_2_slug = 'guida-bracciale-cadute-anziani-2026', related_2_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_2_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_2_tag = 'Guida'
WHERE slug = 'ai-predittiva-sicurezza-anziani' AND related_2_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_3_slug = 'guida-bracciale-cadute-anziani-2026', related_3_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_3_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_3_tag = 'Guida'
WHERE slug = 'ai-predittiva-sicurezza-anziani' AND related_3_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_1_slug = 'guida-bracciale-cadute-anziani-2026', related_1_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_1_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_1_tag = 'Guida'
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND related_1_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_2_slug = 'guida-bracciale-cadute-anziani-2026', related_2_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_2_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_2_tag = 'Guida'
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND related_2_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_3_slug = 'guida-bracciale-cadute-anziani-2026', related_3_title = 'Guida ai Bracciali Cadute Anziani 2026: come scegliere il migliore', related_3_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.', related_3_tag = 'Guida'
WHERE slug = 'come-scegliere-servizio-teleassistenza' AND related_3_slug = 'dispositivo-medico-classe-iia-anziani';
UPDATE blog_articles SET related_1_slug = 'caregiver-distanza-genitori-anziani-estero', related_1_title = 'Caregiver a Distanza: come assistere i genitori anziani dall''estero nel 2026', related_1_excerpt = 'Vivi all''estero? Monitora i tuoi genitori in Italia in tempo reale con eCura.', related_1_tag = 'Famiglia & Distanza'
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND related_1_slug = 'bracciale-anziani-detraibile-19-percento';
UPDATE blog_articles SET related_2_slug = 'caregiver-distanza-genitori-anziani-estero', related_2_title = 'Caregiver a Distanza: come assistere i genitori anziani dall''estero nel 2026', related_2_excerpt = 'Vivi all''estero? Monitora i tuoi genitori in Italia in tempo reale con eCura.', related_2_tag = 'Famiglia & Distanza'
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND related_2_slug = 'bracciale-anziani-detraibile-19-percento';
UPDATE blog_articles SET related_3_slug = 'caregiver-distanza-genitori-anziani-estero', related_3_title = 'Caregiver a Distanza: come assistere i genitori anziani dall''estero nel 2026', related_3_excerpt = 'Vivi all''estero? Monitora i tuoi genitori in Italia in tempo reale con eCura.', related_3_tag = 'Famiglia & Distanza'
WHERE slug = 'bonus-agevolazioni-anziani-2026' AND related_3_slug = 'bracciale-anziani-detraibile-19-percento';
