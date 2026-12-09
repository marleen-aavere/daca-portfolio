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
| [`rollD_müügitulu_trend.png`](images/rollD_müügitulu_trend.png.png) | Müügitulu trend kuude lõikes |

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
- Kasvu allikas. Kasv tuli tehingute arvu kasvust, mitte suuremast ostukorvist:
| Näitaja | 2023 | 2024 | Muutus |
|---|---:|---:|---:|
| Müügitulu | 1 234 759 EUR | 1 470 358 EUR | +19,1% |
| Tehinguid | 4 274 | 5 137 | +20,2% |
| Unikaalseid kliente | 1 755 | 2 113 | +20,4% |
| Keskmine tellimus (AOV) | 288,90 EUR | 286,23 EUR | -0,9% |

## Disainiotsused
- UrbanStyle brändivärv #009B8D (teal) joondiagrammil
- KPI-d üleval, peadiagramm all, kõik mahub ühele ekraanile
- Joondiagrammi y-telg algab nullist, et kasv ei paistaks suuremana kui on
- Sirged jooned punktide vahel (Linear), et iga kuu väärtus oleks täpselt loetav
- Diagramm on kuude, mitte päevade tasemel (päevatasemel on trend müra sees)
- Kaartidel on selged pealkirjad ja kontekst (nt "2023 vs 2024")

## Power BI mõõdikud (DAX)

| Mõõdik | Kirjeldus |
|---|---|
| Kogutulu | Kõigi tehingute müügitulu kokku |
| AOV | Keskmine tellimuse väärtus |
| Aktiivsed kliendid | Unikaalsete klientide arv (tühjad `customer_id` välja jäetud) |
| Kasv % | Müügitulu kasv 2024 vs 2023 |

```dax
Kogutulu = SUM('public sales'[total_price])

AOV = AVERAGE('public sales'[total_price])

Aktiivsed kliendid = FORMAT(DISTINCTCOUNTNOBLANK('public sales'[customer_id]), "#,##0")

Kasv % = DIVIDE(
    CALCULATE([Kogutulu], YEAR('public sales'[sale_date]) = 2024),
    CALCULATE([Kogutulu], YEAR('public sales'[sale_date]) = 2023)
) - 1
```

Lisaks on andmemudelis arvutatud veerg `Kuu`, mida joondiagramm kasutab X-teljel:

```dax
Kuu = DATE(YEAR('public sales'[sale_date]), MONTH('public sales'[sale_date]), 1)
```

## Teostatud analüüs
- 3–4 KPI kaarti: kogutulu, klientide arv, keskmine tellimus (AOV) ja aastane kasv %.
- 1 ülevaatlik diagramm, nt tulu trend.
- Andmed tulevad tabelitest sales ja customers.
- Äritõlgendus investorile.
- Koondvaate paigutus, kuhu lisasime A, B ja C leiud:

## Soovitused


## AI kasutamine
Kasutasin eelnevalt Notebook LM-I lisatud 2 RAG faili Supabase ja Power BI ühendamiseks. Kasutasin Claude'i Power BI mõõdikute (DAX) ja visuaalide seadistamisel, kuna minu jaoks on Power BI uus ja soovisin katsetada erinevaid lahendusi. 

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1aJ2zsLzM0HxBgz4s7BEiEUnqRT1JwQFtlmnDQenz3nw/edit?slide=id.g4dfce81f19_0_45#slide=id.g4dfce81f19_0_45)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-5)