-- =====================================================================
-- Roll B: "Kadunud klientide" tuvastamine
-- Eesmärk: Leida kadunud kliendid, kes pole kunagi midagi ostnud
-- Autor: Marleen Aavere
-- Kuupäev: 2024-11-24
-- ============================================
-- Samm 1
-- ============================================
-- Kliendid, kes pole kunagi midagi ostnud (nimekiri Annale)
SELECT
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.registration_date,
    s.sale_id            
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL; 
-- ============================================
-- Samm 2
-- ============================================
-- Mitu "kadunud" klienti kokku?
SELECT COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL; -- 599 kadunud klienti
-- ============================================
-- Samm 3
-- ============================================
-- Kadunud kliendid linnade kaupa
SELECT
    c.city,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY kadunud_kliente DESC;
-- ============================================
-- Samm 4
-- ============================================
-- Millal kadunud kliendid registreerusid?
SELECT
    c.first_name || ' ' || c.last_name AS klient,
    c.registration_date,
    c.city,
    c.loyalty_tier
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
ORDER BY c.registration_date DESC;

-- Kokku lojaalsustasemega kliendid, kes pole ostnud
SELECT
    c.loyalty_tier,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.loyalty_tier
ORDER BY kadunud_kliente DESC;

-- ============================================
-- Samm 5
-- ============================================
-- Kadunud vs aktiivsed kliendid (võrdlus)
SELECT
    CASE
        WHEN s.sale_id IS NULL THEN 'Kadunud (pole ostnud)'
        ELSE 'Aktiivne (on ostnud)'
    END AS staatus,
    COUNT(DISTINCT c.customer_id) AS kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
GROUP BY
    CASE
        WHEN s.sale_id IS NULL THEN 'Kadunud (pole ostnud)'
        ELSE 'Aktiivne (on ostnud)'
    END; -- Aktiivne 2551 ja kadunud 599

-- =====================================================================
-- EDASIJÕUNUTE TASE (valikuline)
-- =====================================================================
-- Kadunud kliendid registreerimiskuu kaupa — kas on "tühjad" kuud?
SELECT
    DATE_TRUNC('month', c.registration_date) AS registreerimis_kuu,
    COUNT(*) AS kadunud_kliente
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY DATE_TRUNC('month', c.registration_date)
ORDER BY registreerimis_kuu;


