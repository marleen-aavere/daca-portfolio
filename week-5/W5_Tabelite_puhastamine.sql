-- ============================================================
-- Customers ja products tabelite puhastamine
-- ============================================================
-- CUSTOMERS tabeli puhastamine
-- Ees- ja perenimede kombinatsioonide arvu kontroll
SELECT
    COUNT(DISTINCT (first_name, last_name)) AS unikaalseid_nimekombinatsioone 
FROM customers;
-- tulemus enne ühtlustamist: seda esialgset numbrit mul enam ei ole, võibolla on see 2386
-- tulemus pärast ühtlustamist: 2237

-- Ees- ja perenimede ühtlustamine
UPDATE customers
SET
    first_name = INITCAP(TRIM(first_name)),
    last_name = INITCAP(TRIM(last_name));

-- PRODUCTS tabeli puhastamine