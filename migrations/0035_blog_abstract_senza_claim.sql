-- Migration 0035: abstract (description/summary e card correlate) senza claim su certificazione/detrazione.
-- Solo sostituzioni a corrispondenza esatta: se il testo e' gia' stato modificato da admin, la riga non cambia (idempotente).
-- I corpi degli articoli (content) NON vengono toccati: restano al Gruppo E.

-- 1) bonus-agevolazioni-anziani-2026: abstract senza "detrazione 19% e IVA 4%"
UPDATE blog_articles
SET description = 'Prestazione Universale, assegno di assistenza, bonus caregiver: le agevolazioni 2026 per gli anziani, con requisiti e fonti.'
WHERE slug = 'bonus-agevolazioni-anziani-2026'
  AND description = 'Prestazione Universale, assegno di assistenza, bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026 per gli anziani, con requisiti e fonti.';
UPDATE blog_articles
SET summary = replace(summary,
      'Prestazione Universale, assegno di assistenza, bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026 per gli anziani, con requisiti e fonti.',
      'Prestazione Universale, assegno di assistenza, bonus caregiver: le agevolazioni 2026 per gli anziani, con requisiti e fonti.')
WHERE slug = 'bonus-agevolazioni-anziani-2026'
  AND instr(summary, 'bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026') > 0;

-- 2) guida-bracciale-cadute-anziani-2026: abstract senza "Classe IIA"
UPDATE blog_articles
SET description = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.'
WHERE slug = 'guida-bracciale-cadute-anziani-2026'
  AND description = 'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.';
UPDATE blog_articles
SET summary = replace(summary,
      'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.',
      'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.')
WHERE slug = 'guida-bracciale-cadute-anziani-2026'
  AND instr(summary, 'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.') > 0;

-- 3) regalo-genitore-anziano-natale: abstract allineato (gia' corretto su D1 da admin; qui solo per le sorgenti)
UPDATE blog_articles
SET description = replace(description, 'centrale H24, detraibile al 19%.', 'centrale H24.')
WHERE slug = 'regalo-genitore-anziano-natale' AND instr(description, 'detraibile al 19%') > 0;
UPDATE blog_articles
SET summary = replace(summary, 'centrale H24, detraibile al 19%.', 'centrale H24.')
WHERE slug = 'regalo-genitore-anziano-natale' AND instr(summary, 'centrale H24, detraibile al 19%.') > 0;

-- 4) card "Potrebbe interessarti anche" che riportano lo stesso abstract (es. in cadute-in-bagno-anziani-prevenzione)
UPDATE blog_articles SET related_1_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.'
WHERE related_1_slug = 'guida-bracciale-cadute-anziani-2026' AND related_1_excerpt = 'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.';
UPDATE blog_articles SET related_2_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.'
WHERE related_2_slug = 'guida-bracciale-cadute-anziani-2026' AND related_2_excerpt = 'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.';
UPDATE blog_articles SET related_3_excerpt = 'GPS, SOS automatico e centrale H24: tutto per scegliere il bracciale giusto.'
WHERE related_3_slug = 'guida-bracciale-cadute-anziani-2026' AND related_3_excerpt = 'GPS, SOS automatico, Classe IIA: tutto per scegliere il dispositivo giusto.';
UPDATE blog_articles SET related_1_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver: le agevolazioni 2026 per gli anziani, con requisiti e fonti.'
WHERE related_1_slug = 'bonus-agevolazioni-anziani-2026' AND related_1_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026 per gli anziani, con requisiti e fonti.';
UPDATE blog_articles SET related_2_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver: le agevolazioni 2026 per gli anziani, con requisiti e fonti.'
WHERE related_2_slug = 'bonus-agevolazioni-anziani-2026' AND related_2_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026 per gli anziani, con requisiti e fonti.';
UPDATE blog_articles SET related_3_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver: le agevolazioni 2026 per gli anziani, con requisiti e fonti.'
WHERE related_3_slug = 'bonus-agevolazioni-anziani-2026' AND related_3_excerpt = 'Prestazione Universale, assegno di assistenza, bonus caregiver, detrazione 19% e IVA 4%: le agevolazioni 2026 per gli anziani, con requisiti e fonti.';
