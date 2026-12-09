-- ============================================================
-- Roll D: Investor (koondvaade)
-- Eesmärk: Luua investori dashboard, mis vastab kolmele küsimusele: kas UrbanStyle kasvab? kas turundus töötab? kas operatsioonid toimivad?
-- Autor: Marleen Aavere
-- Kuupäev: 2026-12-07
-- ============================================================
-- KPI-d (andmeperiood piiratud: hilisemad ~32 kirjet olid ebakorrapärased)
SELECT SUM(total_price)            AS kogutulu,
       COUNT(DISTINCT customer_id) AS kliendid,
       AVG(total_price)            AS kesk_tellimus
FROM sales
WHERE sale_date < '2025-03-01'; -- Kogutulu 2,9 miljonit eurot, aktiived kliendid: 2551, Keskmine tellimus: 287,56EUR

-- Kasv aastate järgi (2023, 2024, 2025 1.märtsini)
SELECT EXTRACT(YEAR FROM sale_date) AS aasta,
       SUM(total_price)             AS tulu
FROM sales
WHERE sale_date < '2025-03-01'
GROUP BY aasta
ORDER BY aasta; -- 2023: 1 234 758 EUR, 2024: 1 470 358 EUR, 2025: 195 195 EUR

-- Müügitulu trend kuude lõikes
SELECT DATE_TRUNC('month', sale_date) AS kuu,
       SUM(total_price)               AS tulu
FROM sales
WHERE sale_date < '2025-03-01'
GROUP BY kuu
ORDER BY kuu; -- 26 rida

-- Kontroll, palju on kliente ilma ID-ta
SELECT COUNT(*) AS ridu_ilma_kliendita
FROM sales
WHERE sale_date < '2025-03-01'
  AND customer_id IS NULL; -- 984 müügirida

-- Kontroll, igal aastal tehingute arv kokku ja keskmine tellimus
SELECT EXTRACT(YEAR FROM sale_date) AS aasta,
       COUNT(*)                     AS tehinguid,
       AVG(total_price)             AS aov
FROM sales
WHERE sale_date < '2025-03-01'
GROUP BY aasta
ORDER BY aasta;