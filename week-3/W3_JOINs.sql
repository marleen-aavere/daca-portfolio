-- ============================================
--Samm 0: puhastus
-- ============================================
-- Kustuta duplikaadid sales tabelist
DELETE FROM sales
WHERE id NOT IN (
    SELECT MIN(id)
    FROM sales
    GROUP BY sale_id
);

-- Paranda tuleviku kuupäevad
UPDATE sales
SET sale_date = CURRENT_DATE
WHERE sale_date > CURRENT_DATE;

-- Ühtlusta klientide linnanimed (muidu GROUP BY city näitab 50+ varianti 12 asemel)
UPDATE customers
SET city = INITCAP(TRIM(city))
WHERE city IS NOT NULL;

-- Kontrolli tulemusi
SELECT COUNT(*) AS sales_ridu FROM sales;           -- 10 118
SELECT COUNT(DISTINCT city) AS linnu FROM customers; -- 12

-- ============================================
--OSA 1: INNER JOIN
-- ============================================
--1.3 INNER JOIN harjutused
-- 1A. INNER JOIN: kliendid koos nende müükidega
SELECT
    c.first_name,
    c.last_name,
    c.city,
    s.sale_id,
    s.sale_date,
    s.total_price
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
ORDER BY s.total_price DESC;

--1B. Sales ja product tabelite ühendamine, et näha tootenimed koos müüdud kogustega
SELECT
    p.product_name AS toode,
    p.category AS kategooria,
    s.quantity AS kogus,
    s.unit_price AS ühikuhind
FROM sales s
INNER JOIN products p ON s.product_id = p.product_id
ORDER BY s.quantity DESC
LIMIT 15; -- Kõige rohkem müüdud toode on Kas kalleim toode on ka enim müüdud:Mida see ütleb klientide eelistuste kohta:

--1C. Millised kliendid tellisid viimase kuu jooksul?
SELECT
    c.first_name,
    c.last_name,
    c.city,
    s.sale_id,
    s.sale_date,
    s.total_price
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE s.sale_date >= DATE '2026-05-28'
ORDER BY s.sale_date DESC;

SELECT MAX(sale_date) FROM sales; -- 2026-06-28 on viimane kuupäev

-- ============================================
--OSA 2: LEFT JOIN
-- ============================================
--UrbanStyle näide: kõik kliendid, ka need kes pole ostnud
SELECT
    c.first_name,
    c.last_name,
    c.city,
    s.sale_id,
    s.total_price
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
ORDER BY s.total_price DESC NULLS LAST;

--"Kadunud klientide" muster (LEFT JOIN + WHERE IS NULL)
-- Kliendid, kes pole KUNAGI ostnud
SELECT
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.registration_date
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

--2.3
--2A. Leia kliendid, kes pole kunagi ostnud
-- Kadunud kliendid: LEFT JOIN + WHERE IS NULL
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS nimi,
    c.email,
    c.city,
    c.registration_date
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
ORDER BY c.registration_date DESC; --599 klienti, kes pole kunagi ostnud, kõige vanem klient regas 2020-01-02
-- Leiame, millisest linnast on enim kadunud klienti?
SELECT
    c.city AS linn,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY kadunud_kliente DESC; --Tallinn 231 klienti

-- Võrdluseks: INNER JOIN (ainult aktiivsed kliendid)
SELECT COUNT(DISTINCT c.customer_id) AS aktiivseid_kliente
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id; - 2551

--2B. Tooted ilma müügita
SELECT
    p.product_name AS toode,
    p.category AS kategooria,
    p.retail_price AS hind
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL
ORDER BY p.category, p.retail_price DESC; -- 12 müümata toodet, millest aksessuaarid on enim müümata kategooria


--2C.Kadunud klientide analüüs: kirjuta päring, mis grupeerib kadunud kliendid linnade kaupa ja näitab, mitu kadunud klienti on igas linnas
SELECT
    c.city AS linn,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id= s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY kadunud_kliente DESC; --12 rida, kõige rohkem kadunud kliente Tallinnas

-- ============================================
--OSA 3: RIGHT JOIN ja mitme tabli ühendamine
-- ============================================
--RIGHT JOIN on LEFT JOIN-i peegelpilt, ta säilitab kõik read PAREMAST tabelist
-- LEFT JOIN (kõik kliendid):
SELECT c.first_name, s.sale_id
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id;
-- RIGHT JOIN (sama tulemus, aga tabelid vastupidi):
SELECT c.first_name, s.sale_id
FROM sales s
RIGHT JOIN customers c ON s.customer_id = c.customer_id;

--Mitme tabeli ühendamine
SELECT
    c.first_name || ' ' || c.last_name AS klient,
    c.city,
    s.sale_date,
    s.total_price,
    p.product_name,
    p.category,
    s.quantity,
    s.unit_price
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
ORDER BY s.total_price DESC
LIMIT 20;

--3.3
-3A. 3 tabeli JOIN: kes ostis mida?
SELECT
    c.first_name || ' ' || c.last_name AS klient,
    c.city AS linn,
    s.sale_date AS müügi_kuupäev,
    p.product_name AS toode,
    p.category AS kategooria,
    s.quantity AS kogus,
    s.unit_price AS ühikuhind,
    s.total_price AS rea_summa
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
ORDER BY rea_summa DESC
LIMIT 20; -- suurim reasumma on 2170,40, Valga linnast, kategooria jalanõud

--3B. Millised tootekategooriad müüvad igas linnas kõige rohkem?
SELECT
    c.city AS linn,
    p.category AS kategooria,
    COUNT(s.sale_id) AS müüke,
    SUM(s.total_price) AS kogumuuk
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.city, p.category
ORDER BY kogumuuk DESC; 

--3C.Millised kliendid ostavad kõige kallimaid tooteid?
SELECT
    c.first_name || ' ' || c.last_name AS klient,
    c.city AS linn,
    p.product_name AS toode,
    p.category AS kategooria,
    s.unit_price AS ühikuhind
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
ORDER BY s.unit_price DESC
LIMIT 20;
--Millised kategooriad on populaarsed eri linnades?
SELECT
    c.city AS linn,
    p.category AS kategooria,
    COUNT(s.sale_id) AS müüke,
    SUM(s.quantity) AS müüdud_kogus
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.city, p.category
ORDER BY c.city, müüke DESC;


