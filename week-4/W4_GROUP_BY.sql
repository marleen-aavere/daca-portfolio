-- ============================================================
-- SQL Agregatsioon
-- ============================================================
--1.2 Concepts: GROUP BY samm-sammult
-- Ilma GROUP BY-ta
SELECT sale_date, total_price
FROM sales; -- 10 118 rida (iga tellimus eraldi)

--GROUP BY-ga
SELECT
    DATE_TRUNC('month', sale_date) AS kuu,
    SUM(total_price) AS kogukäive
FROM sales
WHERE sale_date >= '2024-01-01'
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY kuu; -- 21 rida tuli, mitte 12, kuna see sales tabelis on rohkem kui 12 kuud. Kontrollime uuesti:

SELECT
    DATE_TRUNC('month', sale_date) AS kuu,
    SUM(total_price) AS kogukäive
FROM sales
WHERE sale_date >= '2024-01-01'
  AND sale_date < '2025-01-01'
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY kuu; -- 12 rida

-- ============================================
-- Harjutus 1.3
-- ============================================
-- 1A. Müük kuude kaupa 2024. aastal
SELECT
    TO_CHAR(sale_date, 'YYYY-MM') AS kuu,
    COUNT(*) AS tellimusi,
    SUM(total_price) AS käive,
    ROUND(AVG(total_price), 2) AS keskmine_tellimus
FROM sales
WHERE sale_date >= '2024-01-01'
  AND sale_date < '2025-01-01'
GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
ORDER BY kuu; -- Lisasin juurde AND sale_date < '2025-01-01', sest sales tabelis on rohkem kui 12 kuud. Kõige kasumlikum kuu oli detsember, kõige halvem kuu käibe poolest oli jaanuar

-- 1B. Müük linnade kaupa
SELECT
    c.city AS linn,
    COUNT(s.sale_id) AS tellimuste_arv,
    SUM(s.total_price) AS kogukäive,
    ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
FROM customers c
JOIN sales s ON s.customer_id = c.customer_id
GROUP BY c.city
ORDER BY kogukäive DESC; -- Suurim kogukäive Tallinnas 1006252.88eurot, Paides on kõige enam tellimusi, aga need on väiksema väärtusega

-- 1C. Toodete arv kategooria kaupa ehk sortiment
SELECT
    category AS kategooria,
    COUNT(*) AS tooteid
FROM products
GROUP BY category
ORDER BY tooteid DESC; -- meeste riided on kõige enim müüdav ja kõige vähem aksessuaarid
-- Käive kategooria kaupa
SELECT
    p.category AS kategooria,
    COUNT(*) AS tellimusi,
    SUM(s.total_price) AS kogukäive,
    ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY kogukäive DESC; -- Suurim käive on jalanõudel (774 035 €), kuigi tellimusi on vähem kui meeste riietel (2031 vs 2266). Meeste riietel on kõige rohkem tellimusi (2266), aga käive on teisel kohal (749 799 €), sest keskmine tellimus on madalam (330,89 € vs 381,11 €). Laste riided on käibelt viimasel kohal (305 844 €) ja keskmine tellimus on kõige väiksem (150,89 €).

-- ============================================
--HAVING ja Agregaatfunktsioonid
-- ============================================
-- WHERE filtreerib üksikuid ridu ENNE grupeerimist, nt ainult 2024. aasta tellimused
SELECT
    DATE_TRUNC('month', sale_date) AS kuu,
    SUM(total_price) AS käive
FROM sales
WHERE sale_date >= '2024-01-01'  -- Filtreer ENNE grupeerimist
GROUP BY DATE_TRUNC('month', sale_date);

-- HAVING filtreerib gruppe PÄRAST grupeerimist. HAVING-us saab kasutada agregaatfunktsioone, nt ainult linnad, kus tellimusi > 10
SELECT
    c.city AS linn,
    COUNT(s.sale_id) AS tellimusi,
    SUM(s.total_price) AS kogukäive
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_date >= '2024-01-01'     -- WHERE: filtreerib read
GROUP BY c.city
HAVING COUNT(s.sale_id) > 10          -- HAVING: filtreerib gruppe
ORDER BY kogukäive DESC;

-- ============================================
-- 2.3 harjutused
-- ============================================
-- 2A. Leia kliendid, kes on ostnud üle 500€
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS nimi,
    COUNT(s.sale_id) AS tellimuste_arv,
    SUM(s.total_price) AS kogukäive
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_price) > 500
ORDER BY kogukäive DESC; -- 1722 klienti, kes on ostnud üle 500 euro; Käibe järgi TOP3 klienti on Tiina Pärn, Priit Rand, Kevin Org; 936 klienti on ostnud üle 1000 euro

-- 2B. Kirjuta päring, mis leiab tooted, kus kategoorias on müüdud üle 3700 ühiku
SELECT
    p.category AS kategooria,
    SUM(s.quantity) AS müüdud_kogus,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind,
    COUNT(DISTINCT p.product_id) AS toodete_arv
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
HAVING SUM(s.quantity) > 3700
ORDER BY müüdud_kogus DESC; -- meeste riided 4121 ühikut ja jalanõud 3737 ühikut
-- Tartu poes tooted, kus kategoorias on müüdud üle 660 ühiku
SELECT
    p.category AS kategooria,
    SUM(s.quantity) AS müüdud_kogu,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind,
    COUNT(DISTINCT p.product_id) AS erinevaid_tooteid
FROM products p
JOIN sales s ON p.product_id = s.product_id
WHERE s.store_location = 'Tartu'
GROUP BY p.category
HAVING SUM(s.quantity) > 660
ORDER BY müüdud_kogu DESC; -- Tartus meeste riided 732 ühikut ja jalanõud 669 ühikut

-- 2C. Näita 2024. aasta müüki Tartu poes kategooriate kaupa, kus müüdud kogus on üle 340 ühiku
SELECT
    p.category AS kategooria,
    SUM(s.quantity) AS müüdud_kogus,
    SUM(s.total_price) AS käive
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.store_location = 'Tartu'
  AND s.sale_date >= '2024-01-01'
  AND s.sale_date < '2025-01-01'    -- WHERE: Tartu poe 2024. aasta read
GROUP BY p.category
HAVING SUM(s.quantity) > 340        -- HAVING: näide, vali piir ise
ORDER BY käive DESC;                -- Meeste riided: müüdud kogus 359 ühikut, käive 63537.5 eurot; Laste riided: müüdud kogus 344 ühikut, käive 27466.87 eurot

-- ============================================
-- CTE-d ja Window functions
-- ============================================
-- Urbanstyle näide. Kuu käive ja kasv
WITH kuu_myyk AS (
    SELECT
        DATE_TRUNC('month', sale_date) AS kuu,
        SUM(total_price) AS käive
    FROM sales
    WHERE sale_date >= '2024-01-01'
    GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
    kuu,
    käive,
    LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu,
    käive - LAG(käive) OVER (ORDER BY kuu) AS kasv
FROM kuu_myyk
ORDER BY kuu;

-- Mitu CTE-d koos
WITH kliendiinfo AS (
    SELECT customer_id, first_name || ' ' || last_name AS nimi, city
    FROM customers
),
kliendi_tellimused AS (
    SELECT
        customer_id,
        COUNT(sale_id) AS tellimusi,
        SUM(total_price) AS kogukäive
    FROM sales
    GROUP BY customer_id
)
SELECT
    k.nimi, k.city,
    kt.tellimusi, kt.kogukäive,
    CASE
        WHEN kt.kogukäive > 1000 THEN 'VIP'
        WHEN kt.kogukäive > 500 THEN 'Aktiivne'
        ELSE 'Tavaline'
    END AS segment
FROM kliendiinfo k
JOIN kliendi_tellimused kt ON k.customer_id = kt.customer_id
ORDER BY kt.kogukäive DESC;

-- ============================================
-- 3.3 harjutused
-- ============================================
-- 3A. 
WITH kuu_myyk AS (
    SELECT
        DATE_TRUNC('month', sale_date) AS kuu,
        SUM(total_price) AS käive
    FROM sales
    WHERE sale_date >= '2024-01-01'
    GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
    kuu,
    käive,
    LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu,
    käive - LAG(käive) OVER (ORDER BY kuu) AS kasv,
    ROUND(
        100.0 * (käive - LAG(käive) OVER (ORDER BY kuu))
        / LAG(käive) OVER (ORDER BY kuu), 1
    ) AS kasv_protsent
FROM kuu_myyk
ORDER BY kuu; -- 2024 aastal kasvas käive jaanuari 85 619 €-lt detsembri 170 623 €-ni, suurim kasv oli detsembris (+54,3%). Suurim langus oli 2025. aasta jaanuaris (-41,7%) pärast detsembri tippu. Märtsist novembrini 2025 andmed puuduvad ja 2026. aasta käibed on väga väikesed (kuni 1409 €/kuu), mistõttu protsentuaalsed muutused on seal eksitavad.

-- 3B. CTE päring, mis segmenteerib kliendid VIP, aktiivne ja tavaline tasemetesse
WITH kliendi_kokkuvote AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS nimi,
        c.city,
        COUNT(s.sale_id) AS tellimuste_arv,
        SUM(s.total_price) AS kogukaive
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
),
segmendid AS (
    SELECT
        nimi, city, tellimuste_arv, kogukaive,
        CASE
            WHEN kogukaive > 1000 THEN 'VIP'
            WHEN kogukaive > 500 THEN 'Aktiivne'
            ELSE 'Tavaline'
        END AS segment
    FROM kliendi_kokkuvote
)
SELECT segment, COUNT(*) AS kliente, ROUND(AVG(kogukaive), 2) AS keskmine_kaive
FROM segmendid
GROUP BY segment
ORDER BY keskmine_kaive DESC; -- VIP kliente 936, keskmine käive 1952.62 eurot; Aktiiseid kliente 786, keskmine käive 739.52 eurot; Tavalised kliendid 829, keskmine käive 257.9 eurot

-- 3C. Ülesanne: Kasuta ROW_NUMBER() funktsiooni, et leida iga kategooria TOP 3 toodet müüdud koguse järgi.
WITH toote_myyk AS (
    SELECT
        p.category,
        p.product_name,
        SUM(s.quantity) AS müüdud_kogus,
        ROW_NUMBER() OVER (
            PARTITION BY p.category
            ORDER BY SUM(s.quantity) DESC
        ) AS koht
    FROM products p
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, müüdud_kogus, koht
FROM toote_myyk
WHERE koht <= 3
ORDER BY category, koht; -- 15 rida; Iga kategooria edukaim toode müüdi 73–83 ühikut. Parim üksikmüüja on jalanõude oxfordid (83 tk). Meeste riietes on kolm parimat peaaegu võrdsed (73, 73, 72), seega seal ei ole selget liidrit.

-- ============================================
-- Integreeriv harjutus
-- ============================================
-- Ülesanne: Kirjuta üks CTE-põhine päring, mis annab Kristile ülevaate TOP 5 linnast koos igakuise trendiga.
WITH linna_myyk AS (
    -- CTE 1: iga linna kogumüük
    SELECT
        c.city AS linn,
        COUNT(DISTINCT s.sale_id) AS tellimusi,
        SUM(s.total_price) AS kogukaive,
        ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    WHERE s.sale_date >= '2024-01-01'
    GROUP BY c.city
    HAVING COUNT(DISTINCT s.sale_id) > 5  -- Filtreeri välja väikesed linnad
),
linna_jarjestus AS (
    -- CTE 2: lisa järjestus
    SELECT
        linn,
        tellimusi,
        kogukaive,
        keskmine_tellimus,
        ROW_NUMBER() OVER (ORDER BY kogukaive DESC) AS koht
    FROM linna_myyk
)
SELECT *
FROM linna_jarjestus
WHERE koht <= 5
ORDER BY koht; -- Alates 2024. aastast on suurima käibega linn Tallinn (571 649 €), järgnevad Tartu (292 500 €) ja Pärnu (226 009 €). Narva ja Viljandi on tunduvalt väiksemad (alla 70 000 €). Keskmine tellimus on kõigis TOP 5 linnades 277–299 € vahel, seega käibe erinevused tulenevad peamiselt tellimuste arvust, mitte tellimuse suurusest.

-- Igakuise trendiga
WITH linna_myyk AS (
    -- CTE 1: iga linna kogumüük
    SELECT
        c.city AS linn,
        COUNT(DISTINCT s.sale_id) AS tellimusi,
        SUM(s.total_price) AS kogukaive,
        ROUND(AVG(s.total_price), 2) AS keskmine_tellimus
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    WHERE s.sale_date >= '2024-01-01'
    GROUP BY c.city
    HAVING COUNT(DISTINCT s.sale_id) > 5
),
linna_jarjestus AS (
    -- CTE 2: lisa järjestus
    SELECT
        linn, tellimusi, kogukaive, keskmine_tellimus,
        ROW_NUMBER() OVER (ORDER BY kogukaive DESC) AS koht
    FROM linna_myyk
),
kuu_kaive AS (
    -- CTE 3: TOP 5 linna kuukäive
    SELECT
        c.city AS linn,
        DATE_TRUNC('month', s.sale_date) AS kuu,
        SUM(s.total_price) AS kaive
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    WHERE s.sale_date >= '2024-01-01'
      AND c.city IN (SELECT linn FROM linna_jarjestus WHERE koht <= 5)
    GROUP BY c.city, DATE_TRUNC('month', s.sale_date)
),
kuu_trend AS (
    -- CTE 4: võrdlus eelmise kuuga linna sees
    SELECT
        linn, kuu, kaive,
        LAG(kuu)   OVER (PARTITION BY linn ORDER BY kuu) AS eelmine_kuu,
        LAG(kaive) OVER (PARTITION BY linn ORDER BY kuu) AS eelmine_kaive
    FROM kuu_kaive
)
SELECT
    t.linn,
    j.koht,
    t.kuu,
    t.kaive,
    CASE WHEN t.eelmine_kuu = t.kuu - INTERVAL '1 month'
         THEN t.eelmine_kaive END AS eelmine_kuu_kaive,
    CASE WHEN t.eelmine_kuu = t.kuu - INTERVAL '1 month'
         THEN ROUND(100.0 * (t.kaive - t.eelmine_kaive) / t.eelmine_kaive, 1)
    END AS kasv_protsent
FROM kuu_trend t
JOIN linna_jarjestus j ON t.linn = j.linn
ORDER BY j.koht, t.kuu; -- 2024. aastal kasvas käive kõigis TOP 5 linnas (Tallinn, Tartu, Pärnu, Narva, Viljandi) jaanuarist detsembrini, kõige rohkem Pärnus (+158%) ja Tallinnas (+104%). Kõigis linnades oli detsember tugev tippkuu (+41% kuni +138%), millele järgnes jaanuaris 2025 järsk langus (-34% kuni -55%), mis viitab hooajalisele mustrile. Tallinn on kõige stabiilsem ja suurim; Narva ja Viljandi käibed on väikesed ja kõikuvad. Andmetes on lünk märtsist novembrini 2025 ning hilisemad kuud on väga väikese käibega, mistõttu trendi saab usaldusväärselt hinnata ainult perioodi 2024-01 kuni 2025-02 kohta.


-- ============================================
-- Küsimus 10. Kirjuta SQL päring, mis leiab TOP 3 kategooriat kogumüügi järgi. Kasuta sales ja products tabeleid
-- ============================================
SELECT
    p.category AS kategooria,
    SUM(s.total_price) AS kogumyyk
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY kogumyyk DESC
LIMIT 3; -- jalanõud, meeste riided, naiste riided

