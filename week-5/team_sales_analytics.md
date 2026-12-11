# UrbanStyle – Visualiseerimise disain (Nädal 5)

## Meeskond

| Grupi liige | Roll | Analüüsi teema |
|-------------|------|----------------|
| Marje Piirisild | Roll A | Kristi (CEO) |
| Sigrid Nieländer | Roll B | Anna (turundus) |
| Maarja Valmas | Roll C | Liis (operatisoonid) |
| Marleen Aavere | Roll D | Investor (koondvaade) |

## Ülevaade

Peamine küsimus: "Kas UrbanStyle on investeerimisväärne?" 
Eesmärk on luua üks investori dashboard, mis vastab kolmele küsimusele:
- kas UrbanStyle kasvab (roll A),
- kas turundus töötab (roll B),
- kas operatsioonid toimivad (roll C).

## Failid

| Fail | Sisu |
| --- | --- |
| [`W5_Grupitöö.sql`](W5_Grupitöö.sql) | Roll D päringud koos tulemustega |
| [`rollD_KPId.png`](images/rollD_KPId.png) | KPI-d: kogutulu, kliendid ja keskmine tellimus (AOV) |
| [`rollD_kasv.png`](images/rollD_kasv.png) | Aastate järgi kasv (2023, 2024, 2025 märtsini) |
| [`rollD_müügitulu_trend.png`](images/rollD_müügitulu_trend.png) | Müügitulu trend kuude lõikes |
| [`rollD_dashboard.png`](images/rollD_dashboard.png) | Roll D dashboard |
| [`rollD_investori_koondvaade.png`](images/rollD_investori_koondvaade.png) | Investori koondvaade |

## Peamised leiud - Roll D: Investor (koondvaade) + juhtroll

| Näitaja | Väärtus |
|---|---|
| Kogutulu | 2,90 M EUR |
| Aktiivsed kliendid | 2 551 |
| Keskmine tellimus (AOV) | 287,56 EUR |
| Kasv 2024 vs 2023 | +19,1% (1,23 M → 1,47 M EUR) |

## Äritõlgendus
- Trend. Kuine müügitulu on kasvanud umbes 80 000 EUR-ilt (jaan. 2023) rekordini ~171 000 EUR (dets. 2024). Aastakasv 2024 vs 2023 on +19% (1,23 M → 1,47 M EUR).
- Hooajalisus. Tipud on suvekuudel ja detsembris, nõrgim kuu on iga aasta jaanuar.
- Kanalid: pood on kolme kaupluse (Tallinn, Tartu, Pärnu) summa. Tallinn üksi (1,09 M) on veidi suurem kui online (1,01 M).
- Kasvu allikas. Kasv tuli tehingute arvu kasvust, mitte suuremast ostukorvist:
| Näitaja | 2023 | 2024 | Muutus |
|---|---:|---:|---:|
| Müügitulu | 1 234 759 EUR | 1 470 358 EUR | +19,1% |
| Tehinguid | 4 274 | 5 137 | +20,2% |
| Unikaalseid kliente | 1 755 | 2 113 | +20,4% |
| Keskmine tellimus (AOV) | 288,90 EUR | 286,23 EUR | -0,9% |

## Disainiotsused
- Kaks põhivärvi: tumesinine #09124F (2023, pood, pealkirjad) ja rohekassinine #5A9E8F (2024, online, tulbad); oranž #C8693A ainult kõrgeima müügitulu märkel
- KPI-d üleval, trend keskel, jaotused all, kokkuvõte lõpus, kõik mahub ühele ekraanile
- Joondiagrammi y-telg algab nullist, et kasv ei paistaks suuremana kui on
- Diagramm on kuude, mitte päevade tasemel (päevatasemel on trend müra sees)
- X-teljel on eestikeelsed kuunimed õiges järjekorras (eraldi Calendar-tabel)
- Kõik elemendid on joondatud samale servale, vahed 20 px ja nurgad 8 px
- Pealkirjades on ühik (EUR) ja kaartidel selge kontekst (nt "2024 vs 2023")

## Power BI mõõdikud (DAX)

| Mõõdik | Kirjeldus |
|---|---|
| Kogutulu | Kõigi tehingute müügitulu kokku |
| AOV | Keskmine tellimuse väärtus |
| Aktiivsed kliendid | Unikaalsete klientide arv (tühjad `customer_id` välja jäetud) |
| Kasv % | Müügitulu kasv 2023 vs 2024 |

### Calendar-tabel
Calendar = CALENDAR(DATE(2023, 1, 1), DATE(2024, 12, 31))

Seos: `Calendar[Date]` (1) → `public sales[sale_date]` (*), cross-filter Single. Tabel on märgitud kuupäevatabeliks.

### Calendar-tabeli veerud
Month nr = MONTH('Calendar'[Date])

Year = YEAR('Calendar'[Date])

Month name =
SWITCH(
    MONTH('Calendar'[Date]),
    1, "jaan", 2, "veebr", 3, "märts", 4, "apr",
    5, "mai", 6, "juuni", 7, "juuli", 8, "aug",
    9, "sept", 10, "okt", 11, "nov", 12, "dets"
)

Sortimine: `Month name` sorteeritakse `Month nr` järgi.

### Mõõdikud
Kogutulu (EUR) = SUM('public sales'[total_price])

Aktiivsed kliendid = FORMAT(DISTINCTCOUNTNOBLANK('public sales'[customer_id]), "#,##0")

Keskmine tellimus (EUR) = AVERAGE('public sales'[total_price])

Kasv % =
DIVIDE(
    CALCULATE([Kogutulu (EUR)], YEAR('public sales'[sale_date]) = 2024),
    CALCULATE([Kogutulu (EUR)], YEAR('public sales'[sale_date]) = 2023)
) - 1

Aastane kasv (2024 vs 2023) =
VAR x = [Kasv %]
RETURN IF(x >= 0, "▲ +", "▼ ") & FORMAT(ABS(x), "0%")

Kasv periood = "2024 vs 2023"

Kasv värv = IF([Kasv %] >= 0, "#2E7D32", "#C62828")

### Müügitabeli arvutatud veerg (public sales)
Kauplus =
VAR Asukoht = LOWER(TRIM('public sales'[store_location]))
RETURN
    SWITCH(
        TRUE(),
        ISBLANK('public sales'[store_location]) || Asukoht = "", "Online",
        CONTAINSSTRING(Asukoht, "tallinn"), "Tallinn",
        CONTAINSSTRING(Asukoht, "tartu"), "Tartu",
        CONTAINSSTRING(Asukoht, "pärnu") || CONTAINSSTRING(Asukoht, "parnu"), "Pärnu",
        "Online"
    )

## Teostatud analüüs
- 3–4 KPI kaarti: kogutulu, klientide arv, keskmine tellimus (AOV) ja aastane kasv % ning 1 ülevaatlik diagramm, nt tulu trend [`rollD_dashboard.png`](images/rollD_dashboard.png)
- Andmed tulevad tabelitest sales ja customers.
- Äritõlgendus investorile.
- Koondvaate paigutus, kuhu lisasin A, B ja C leiud [`rollD_investori_koondvaade.png`](images/rollD_investori_koondvaade.png)

## Soovitused

Soovitus investorile: kasvatada online-müüki, mis on juba Tallinna poega peaaegu samal tasemel, ja toetada Tartu ning Pärnu kasvu.

## AI kasutamine
Kasutasin eelnevalt Notebook LM-I lisatud 2 RAG faili Supabase ja Power BI ühendamiseks. Kasutasin Claude'i Power BI mõõdikute (DAX) ja visuaalide seadistamisel, kuna minu jaoks on Power BI uus ja soovisin katsetada erinevaid lahendusi. 

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1Ex5p7IgDrlWcLwokShYSm8_TwCn4OjXXnUfHgOiuyrk/edit?slide=id.g29dafa2afa8_0_3#slide=id.g29dafa2afa8_0_3)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-5)