-- Migration 0033: rimozione dei riferimenti interni all'articolo ritirato
-- "ecura-vs-seremy-confronto-2026" (ora risponde HTTP 410 da functions/blog/[slug].js).
-- Nessun redirect e nessun contenuto sostitutivo: i link vengono solo tolti.
-- La riga dell'articolo in blog_articles NON viene toccata (materiale per la valutazione legale).

-- 1) link inline in "convincere-genitore-anziano-bracciale": rimossa l'intera parentesi
UPDATE blog_articles
SET content = replace(content,
      ' (se volete valutare anche i servizi sul mercato, c’è il <a href="/blog/ecura-vs-seremy-confronto-2026/">confronto 2026 tra i principali servizi</a>)',
      '')
WHERE instr(content, '<a href="/blog/ecura-vs-seremy-confronto-2026/">confronto 2026 tra i principali servizi</a>)') > 0;

-- 2) card "Potrebbe interessarti anche": svuotate le eventuali card che puntano all'articolo
UPDATE blog_articles SET related_1_slug = NULL, related_1_title = NULL, related_1_excerpt = NULL, related_1_tag = NULL
WHERE related_1_slug = 'ecura-vs-seremy-confronto-2026';
UPDATE blog_articles SET related_2_slug = NULL, related_2_title = NULL, related_2_excerpt = NULL, related_2_tag = NULL
WHERE related_2_slug = 'ecura-vs-seremy-confronto-2026';
UPDATE blog_articles SET related_3_slug = NULL, related_3_title = NULL, related_3_excerpt = NULL, related_3_tag = NULL
WHERE related_3_slug = 'ecura-vs-seremy-confronto-2026';
