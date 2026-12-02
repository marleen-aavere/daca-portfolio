-- ============================================================
-- Roll C: Inventuuristatistika
-- Eesmärk: Analüüsi tootekategooriaid, laoseisu ja müüdud vs laos suhteid. Kasuta GROUP BY, HAVING ja window functions, et leida probleemsed kategooriad.
-- Autor: Marleen Aavere
-- Kuupäev: 2026-12-01
-- ============================================================
-- Samm 1
-- ============================================================
-- Tootekategooriate koondandmed. Koosta ülevaade kategooriate kaupa:
SELECT
  p.category,
  COUNT(DISTINCT p.product_id) AS tooteid,
  ROUND(AVG(p.retail_price), 2) AS keskmine_hind,
  MIN(p.retail_price) AS min_hind,
  MAX(p.retail_price) AS max_hind
FROM products p
WHERE p.product_id < 1351                       -- Lisasin juurde, et vältida duplikaate ja saada korrektsed andmed
GROUP BY p.category
ORDER BY tooteid DESC;                          -- Kokku 5 kategooriat ja 350 toodet. Tooteid on kõige rohkem meesteriiete kategoorias (81). Kõige vähem on aksessuaare (62). Kõige kallimad on jalanõud, nende keskmine hind on 212,41 eurot ja kallim toode maksab 434,08 eurot. Kõige odavamad on lasteriided (keskmine hind 85,88), mis on alla poole meeste- ja naisteriiete keskmisest.
-- ============================================================
-- Samm 2
-- ============================================================
-- Müüdud vs laos: kirjuta ise päring, ühendades sales ja products tabeleid
SELECT
  p.category,
  COUNT(DISTINCT p.product_id)                      AS müügiga_tooted,
  SUM(s.quantity)                                   AS müüdud_kokku,
  ROUND(SUM(s.quantity)::numeric
        / COUNT(DISTINCT p.product_id), 2)          AS keskmine_müüdud_toote_kohta
FROM products p
JOIN sales s ON s.product_id = p.product_id
GROUP BY p.category
HAVING SUM(s.quantity) > 3500
ORDER BY müüdud_kokku DESC;                         -- Panin piiriks 3500, kuna soovisin eemaldada selgelt väikseima müügiga kategooria ehk aksessuaarid. Müüdud kokku on neljas kategoorias 15 148 ühikut. Müük on suurim meesteriietel (4121) ja väikseim naisteriietel (3604)
-- ============================================================
-- Samm 3
-- ============================================================
-- Toodete järjestus kategooria sees: kasuta window function'i
SELECT
  p.product_name,
  p.category,
  p.retail_price,
  ROW_NUMBER() OVER (
    PARTITION BY p.category
    ORDER BY p.retail_price DESC
  ) AS koht_kategoorias
FROM products p;                  -- Kõige kallim toode on jalanõude kategoorias (Õhuline sünteetiline sporditossud, 434,08 €), kõige odavam aksessuaaride kategoorias (Vintage villane kangasvöö, 13,53 €). Kontrollpäringuga tuvastasin (allpool), et products tabelis on 12 toodet, mis esinevad kaks korda sama nime ja hinnaga (aksessuaarid 5, jalanõud 2, laste_riided 2, naiste_riided 2, meeste_riided 1). Seetõttu on toodete arv tegelikult 350, mitte 362.

-- Duplikaatide kontroll:
SELECT
  p.product_id,
  p.product_name,
  p.retail_price,
  COALESCE(SUM(s.quantity), 0) AS muudud
FROM products p
LEFT JOIN sales s ON s.product_id = p.product_id
WHERE (p.product_name, p.retail_price) IN (
  SELECT product_name, retail_price
  FROM products
  GROUP BY product_name, retail_price
  HAVING COUNT(*) > 1
)
GROUP BY p.product_id, p.product_name, p.retail_price
ORDER BY p.product_name, p.product_id;              -- Need 12 duplikaati langevad kokku 12 müümata tootega, seega müümata tooted on andmekvaliteedi probleem, mitte müügiprobleem.
-- ============================================================
-- LISAÜLESANNE
-- ============================================================
-- TOP 3 toodet igas kategoorias ja müügi jaotus. TOP 3 võtan müüdud koguse järgi ja jaotuse näitan toote osakaaluna kategooria müügist. Duplikaadid on filtriga välja jäetud.
WITH toote_muuk AS (
  SELECT
    p.category,
    p.product_id,
    p.product_name,
    SUM(s.quantity) AS muudud
  FROM products p
  JOIN sales s ON s.product_id = p.product_id
  WHERE p.product_id < 1351
  GROUP BY p.category, p.product_id, p.product_name
),
jarjestus AS (
  SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY category ORDER BY muudud DESC) AS koht,
    SUM(muudud)  OVER (PARTITION BY category)                      AS kategooria_kokku
  FROM toote_muuk
)
SELECT
  category,
  koht,
  product_name,
  muudud,
  ROUND(100.0 * muudud / kategooria_kokku, 2) AS osakaal_kategooria_muugist_pct
FROM jarjestus
WHERE koht <= 3
ORDER BY category, koht;                  -- Igas kategoorias müüvad kõige paremini pigem tavalised tooted ja vahe nende vahel on väike. TOP 1 tooted: aksessuaarides Stiilne puust müts (78), jalanõudes Moodne seemisnahkne oxfordid (83), lasteriietes Minimalistlik villane pühapäevakleit (81), meesteriietes Elegantne flanellne cargo püksid (73), naisteriietes Sportlik siidine cargo püksid (77). Müük on ühtlane: iga TOP 3 moodustab kategooria müügist vaid umbes 5–7% ja TOP 1 ning TOP 3 vahe on 1–8 ühikut. Järeldus: ükski toode ei domineeri, seega ei sõltu müük mõnest üksikust "staarist".

-- AI soovitas ka uurida käivet (netos) vastavalt kategooriale kogu perioodi ulatuses ning kirjutas mulle päringu:
SELECT
  p.category,
  SUM(s.quantity)                                   AS muudud_uhikuid,
  ROUND(SUM(s.total_price), 2)                      AS kaive,
  ROUND(SUM(s.total_price) / SUM(s.quantity), 2)    AS keskmine_hind_uhiku_kohta,
  ROUND(100.0 * SUM(s.total_price)
        / SUM(SUM(s.total_price)) OVER (), 1)       AS kaibe_osakaal_pct
FROM products p
JOIN sales s ON s.product_id = p.product_id
WHERE p.product_id < 1351
GROUP BY p.category
ORDER BY kaive DESC;