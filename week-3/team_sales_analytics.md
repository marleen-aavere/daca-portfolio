# Nädal 3 – Meeskonnatöö kokkuvõte (Sales Analytics)

## Meeskond

| Nimi | Roll (Nädal 3) |
|---|---|
| Maarja Valmas| A: Müük + Kliendid (INNER JOIN) |
| Marleen Aavere | B: Kliendid ilma ostudeta (LEFT JOIN) |
| Marje Piirisild | C: Tooted + Inventuur (LEFT JOIN) |
| Sigrid Nieländer | D: Turundus + Müük (INNER JOIN)|

## Ülevaade
Analüüsisin klientide ja müügi tabeleid LEFT JOIN-iga, et tuvastada kliendid, kes on registreerunud, kuid pole kunagi ostnud.

## Failid

| Fail | Sisu |
| --- | --- |
| [`W3_Grupitöö.sql`](W3_Grupitöö.sql) | Roll B päringud koos tulemustega |
| [`rollB_1_kliendid.png`](images/rollB_1_kliendid.png) | Kliendid, kes pole kunagi ostnud? |
| [`rollB_2_kadunud_kliendid.png`](images/rollB_2_kadunud_kliendid.png) | Mitu kadunud klienti on kokku? |
| [`rollB_3_linnad.png`](images/rollB_3_linnad.png) | Kadunud kliendid linnade kaupa |
| [`rollB_4_registreerimine.png`](images/rollB_4_registreerimine.png) | Millal kadunud kliendid registreerusid? |
| [`rollB_5_lojaalsus.png`](images/rollB_5_lojaalsus.png) | Lojaalsustasemega kliendid kokku, kes pole ostnud |
| [`rollB_6_võrdlus.png`](images/rollB_6_võrdlus.png) | Kadunud vs aktiivsed kliendid |
| [`rollB_7_registreerimiskuu.png`](images/rollB_7_registreerimiskuu.png) | Kadunud kliendid registreerimiskuu kaupa — kas on "tühjad" kuud? |

## Peamised leiud
- 599 klienti 3150-st (19%) pole kunagi ostnud, ehk iga viies.
- 72% kadunutest elab Tallinnas (231), Tartus (133) ja Pärnus (70).
- Ostudeta registreerujate arv kasvas 2024. aasta lõpus järsult: haripunkt 53 kuus (2023. aastal keskmiselt 7).
- 44 gold-taseme klienti pole midagi ostnud.

## Teostatud analüüs
- `customers LEFT JOIN sales` + `WHERE sale_id IS NULL`
- Võrdlus aktiivsete klientidega (2551 vs 599).
- Jaotus linnade, lojaalsustaseme ja registreerimiskuu järgi.

## Soovitused
- Kontrolli, kuidas lojaalsustasemeid antakse, sest gold-tase peaks tähendama aktiivset klienti.
- Selgita välja, mis tõi 2024. aasta lõpus palju registreerujaid, kes pole siiani ostnud, ja miks nad ostuni ei jõudnud.
- Puhastada kliendiandmed (duplikaadid, tühikud ja tähesuurus nimedes), et andmed ei oleks moonutatud.

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1V4vecJNvkw2XtjDkeAVUFLFo_mmHsj9XPD9e25hJWoQ/edit?slide=id.p1#slide=id.p1)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-3)

