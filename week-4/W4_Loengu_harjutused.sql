-- ============================================================
-- Loengu harjutused: SQL agregartsioon
-- ============================================================
-- Anna kliendite lõikes iga kliendi tehingute arv ja kogukäive

SELECT c.customer_id, c.first_name, c.last_name,
        count(s.invoice_id) as tehingute_arv,
        sum(s.total_price) as kliendi_käive
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE c.city = 'Tallinn'
GROUP BY c.customer_id, c.first_name, c.last_name -- 2551 rida 
  HAVING count(s.invoice_id) >= 10                -- tingimus gruppide kohta
ORDER BY kliendi_käive DESC; 

-- Anna TOP10 käibega kliendid

SELECT c.customer_id, c.first_name, c.last_name,
        count(s.invoice_id) as tehingute_arv,
        sum(s.total_price) as kliendi_käive
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY kliendi_käive desc
LIMIT 10; --Tiina Pärn esikohal (27668,02 käibega) tehingute arv 73. Sama asi, aga teise päringuga:
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY sum(s.total_price) desc
LIMIT 10;

-- CTE: Missugused on meie TOP10 klientide 5 enim ostetud toodet?

-- 1) Kes on meie TOP10 kliendid (anna customer_id loetelu)?
-- 2) Anna sales_tabelist nende klientide tehingud, kelle customer_id on eelmises punktis saadud loetelus?
-- 3) Anna punktis 2 saadud nimekirjast TOP5 tooted (product_id)?
-- 4) Anna products tabelist punktis 3 saadud toodete andmed

-- 1) 3618, 3350, 2997,..., 2154, 3722
SELECT s.customer_id, sum(s.total_price), c.first_name, c.last_name
FROM sales s join customers c on c.customer_id = s.customer_id
WHERE s.customer_id IS NOT null
GROUP BY s.customer_id, c.first_name, c.last_name
ORDER BY sum(s.total_price) desc
limit 10;

-- 2) 718 tootekoodi, mida meie kliendid on ostnud. Unikaalseid ehk distcint 308
SELECT distinct s.product_id FROM sales s
WHERE customer_id IN (
  SELECT s.customer_id FROM sales s join customers c on c.customer_id = s.customer_id
WHERE s.customer_id IS NOT null GROUP BY s.customer_id ORDER BY sum(s.total_price) desc limit 10
);

-- 3) 1293, 1295, 1221, 1069, 1096
SELECT product_id -- top10 klientide käive
FROM (
  SELECT distinct s.product_id, sum(total_price) AS reakäive FROM sales s
  WHERE customer_id IN (
    SELECT s.customer_id FROM sales s join customers c on c.customer_id = s.customer_id
    WHERE s.customer_id IS NOT null GROUP BY s.customer_id ORDER BY sum(s.total_price) desc limit 10
    )
    GROUP BY s.product_id
) AS Vahetabel
GROUP BY product_id
ORDER BY sum(reakäive) desc
LIMIT 5;

-- 4)
SELECT * from products
WHERE product_id IN (
    SELECT product_id 
    FROM (
      SELECT distinct s.product_id, sum(total_price) AS reakäive FROM sales s
      WHERE customer_id IN (
        SELECT s.customer_id FROM sales s join customers c on c.customer_id = s.customer_id
        WHERE s.customer_id IS NOT null GROUP BY s.customer_id ORDER BY sum(s.total_price) desc limit 10
      )
      GROUP BY s.product_id
  ) AS Vahetabel
  GROUP BY product_id
  ORDER BY sum(reakäive) desc
  LIMIT 5
); -- Nüüd tuleb sama päring CTE-na: (CTE alampäringute lihtsamini loetav süntaks - aga mitte ainult)
with
    Kliendikoodid as (
      SELECT s.customer_id FROM sales s join customers c on c.customer_id = s.customer_id WHERE s.customer_id IS NOT null GROUP BY s.customer_id ORDER BY sum(s.total_price) desc limit 10
    ),
    Tootekoodid as (
      SELECT s.product_id, sum(total_price) as reakäive
      FROM sales s JOIN Kliendikoodid k ON s.customer_id = k.customer_id
      GROUP BY s.product_id
      -- WHERE s.customer_id IN (k.customer_id): pole vaja sest inner join on
    ),
    TOP5Tooted as (
      SELECT t.product_id
      FROM Tootekoodid t
      GROUP By t.product_id
      ORDER BY sum(reakäive) desc
      limit 5
    )
SELECT * 
FROM products p
JOIN TOP5Tooted t on p.product_id = t.product_id

-- esitlusest päring
WITH kuu_myyk AS (
    SELECT
        DATE_TRUNC('MONTH', sale_date) AS kuu,
        SUM(total_price) AS käive
    FROM sales
    WHERE sale_date >= '2024-01-01'
    GROUP BY DATE_TRUNC('MONTH', sale_date)
)
SELECT kuu, käive,
    LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu
FROM kuu_myyk
ORDER BY kuu;