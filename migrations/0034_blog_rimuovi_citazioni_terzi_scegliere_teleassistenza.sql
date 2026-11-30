-- Migration 0034: rimozione di ogni citazione di marchi di terzi dall'articolo
-- "come-scegliere-servizio-teleassistenza" (decisione del titolare del 30/11/2026).
-- Solo UPDATE mirati (replace) e idempotenti: se la stringa non c'e' piu', non succede nulla.
-- Nessun contenuto sostitutivo con nomi di terzi; nessun redirect.

-- 1) frase con il link al sito di un terzo ("distinguo tra telesoccorso e teleassistenza")
UPDATE blog_articles
SET content = replace(content,
      ' Il <a href="https://www.seremy.it/2022/04/12/telesoccorso-e-teleassistenza-come-funzionano/" rel="nofollow">distinguo tra telesoccorso e teleassistenza</a> è spiegato anche da operatori di questo stesso mercato.',
      '')
WHERE slug = 'come-scegliere-servizio-teleassistenza'
  AND instr(content, 'https://www.seremy.it/2022/04/12/telesoccorso-e-teleassistenza-come-funzionano/" rel="nofollow">distinguo tra') > 0;

-- 2) esempio nominale di sistema fisso -> descrizione generica, senza marchio
UPDATE blog_articles
SET content = replace(content,
      '</strong> — basi collegate alla linea telefonica con pulsante e vivavoce (per esempio il <a href="https://www.beghelli.it/it/" rel="nofollow">Salvalavita Home di Beghelli</a>), o pulsanti',
      '</strong> — alcuni produttori offrono basi collegate alla linea telefonica con pulsante e vivavoce, o pulsanti')
WHERE slug = 'come-scegliere-servizio-teleassistenza'
  AND instr(content, 'Salvalavita Home di Beghelli</a>), o pulsanti') > 0;

-- 3) link interno alla pagina eliminata /recensioni-ecura-seremy-beghelli/ (resta il rimando alla FAQ)
UPDATE blog_articles
SET content = replace(content,
      ' e il <a href="/recensioni-ecura-seremy-beghelli/">confronto tra le soluzioni sul mercato</a>)',
      ')')
WHERE slug = 'come-scegliere-servizio-teleassistenza'
  AND instr(content, '<a href="/recensioni-ecura-seremy-beghelli/">confronto tra le soluzioni sul mercato</a>)') > 0;

-- 4) voci dell'elenco delle fonti
UPDATE blog_articles
SET content = replace(replace(content,
      '<li><a href="https://www.beghelli.it/terms/global/it/telesoccorso1" rel="nofollow">Beghelli — Condizioni generali del servizio di telesoccorso</a>: esempio pubblico di contratto di telesoccorso con dispositivo e canone.</li>' || char(10),
      ''),
      '<li><a href="https://www.beghelli.it/terms/global/it/telesoccorso1" rel="nofollow">Beghelli — Condizioni generali del servizio di telesoccorso</a>: esempio pubblico di contratto di telesoccorso con dispositivo e canone.</li>',
      '')
WHERE slug = 'come-scegliere-servizio-teleassistenza'
  AND instr(content, 'beghelli.it/terms/global/it/telesoccorso1') > 0;

UPDATE blog_articles
SET content = replace(replace(content,
      '<li><a href="https://www.seremy.it/2022/04/12/telesoccorso-e-teleassistenza-come-funzionano/" rel="nofollow">Seremy — Telesoccorso e teleassistenza: come funzionano</a>: la distinzione spiegata da un operatore del settore.</li>' || char(10),
      ''),
      '<li><a href="https://www.seremy.it/2022/04/12/telesoccorso-e-teleassistenza-come-funzionano/" rel="nofollow">Seremy — Telesoccorso e teleassistenza: come funzionano</a>: la distinzione spiegata da un operatore del settore.</li>',
      '')
WHERE slug = 'come-scegliere-servizio-teleassistenza'
  AND instr(content, 'seremy.it/2022/04/12/telesoccorso-e-teleassistenza-come-funzionano/" rel="nofollow">Seremy') > 0;
