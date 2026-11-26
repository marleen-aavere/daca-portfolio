-- ============================================
--Kliendiraport
-- ============================================
--Päring 1: TOP 20 klienti koos tootekategooriatega
SELECT
    c.first_name || ' ' || c.last_name AS klient,
    c.city AS linn,
    p.category AS kategooria,
    SUM(s.total_price) AS kogumuuk
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city, p.category
ORDER BY kogumuuk DESC
LIMIT 20;

--Päring 2: Kadunud kliendid linnade kaupa
SELECT
    c.city AS linn,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY kadunud_kliente DESC;

--Päring 3: Müümata tooted kategooriate kaupa
SELECT
    p.category AS kategooria,
    COUNT(*) AS muumata_tooteid,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id 
WHERE s.sale_id IS NULL
GROUP BY p.category
ORDER BY muumata_tooteid DESC;

--Küsimus 10. Kirjuta SQL päring, mis leiab TOP 5 tootekategooriat kogumüügi järgi. Kasuta sales ja products tabeleid
SELECT
    p.category AS kategooria,
    SUM(s.total_price) AS kogumuuk
FROM sales s
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY kogumuuk desc
LIMIT 5;