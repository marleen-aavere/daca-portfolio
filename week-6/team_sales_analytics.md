# UrbanStyle – Visualiseerimise disain (Nädal 5)

## Meeskond

| Grupi liige | Roll | Analüüsi teema |
|-------------|------|----------------|
| Marleen Aavere | Roll A | Tallinna kaupluse dashboard + slaidid |
| Marje Piirisild | Roll B | Tartu kauplus  |
| Sigrid Nieländer  | Roll C | Pärnu kauplus + Githubi read.me |
| Maarja Valmas | Roll D | E-pood |

## Ülevaade

Eesmärk on luua Tallinna kaupluse interaktiivne dashboard (filter `store_location = 'Tallinn'`) koos andmelooga. Tallinn on peakontor ja suurim kauplus, seega pidi dashboard näitama nii tugevusi kui kasvuvõimalusi. Väljund: 3–5 diagrammi, juhtide kokkuvõte (3–5 järeldust), vähemalt 2 annotatsiooni, 1 viitejoon ja andmelugu (3–4 lauset).

## Failid

| Fail | Sisu |
| --- | --- |
| [`Urbanstyle_Tallinn_kauplus_dashboard.png`](images/Urbanstyle_Tallinn_kauplus_dashboard.png) | Roll D Tallinna dashboard png |
| [`Urbanstyle_Tallinna_kauplus_dashboard.pdf`](Urbanstyle_Tallinna_kauplus_dashboard.pdf) | Roll D Tallinna dashboard pdf |

## Peamised leiud - Roll A: Tallinn
- Tallinn tõi **1,09M €** käivet 3 801 tellimusest, keskmine tellimus on 287,31 € ja käive kasvas 2024. aastal **+11%** võrreldes 2023-ga.
- Tugevaim kuu on **detsember 2024** (~64K €, ~+40% vs 2023), madalaim **veebruar 2023** (~30K €). Keskmine kuukäive on ~42K €. Septembris on mõlemal aastal ka selge langus.
- TOP 5 toote käive jääb vahemikku 9,3K–10,5K €, seega ükski toode ei domineeri.
- Lojaalsustasemete järgi on kliente kokku 1 789, neist ~40% on tasemeta.

| Toode (TOP 5 käibe järgi) | Käive (€) |
|---|---|
| Praktiline džersii seelik | ~10,5K |
| Õhuline sünteetiline kõrge kontsaga kingad | ~10,5K |
| Vintage tweed kampsun | ~9,7K |
| Minimalistlik džersii polo särk | ~9,4K |
| Boheemlaslik puuvillane tuulejope | ~9,3K |

| Lojaalsustase | Kliente | Osakaal |
|---|---|---|
| tasemeta | 713 | 39,8% |
| hõbe | 405 | 22,6% |
| kuld | 356 | 19,9% |
| pronks | 315 | 17,6% |

- Annotatsioonid:
1) "Madalaim müügitulu. Veebr 2023: ~30K €. Talvine madalseis, planeeri talvekampaania", 
2) "Kõrgeim müügitulu. Dets 2024: ~64K € (+40% vs 2023). Jõulumüük, varu ette"
- Viitejoon: keskmine kuukäive 42K €

## Andmelugu

Tallinn on meie suurim kauplus. 2023–2024 kogukäive oli 1,09 miljonit eurot, mis kasvas 2024. aastal 11% . Tellimusi oli selle perioodi jooksul 3 801 ja keskmise tellimuse väärtus 287 eurot.
Kasv ei ole aga ühtlane. Joondiagrammilt on näha, et detsember 2024 oli kogu perioodi tugevaim kuu, umbes 40% kõrgem kui aasta varem. Tõenäoliselt on põhjuseks jõulumüük.. Soovitus on jätkata jõulueelsete kampaaniatega ja samuti varuda kaupa piisavalt.
Nõrgim kuu on veebruar. Veebruaris jääb müük mõlemal aastal alla keskmise (mis on 42 000 €). Arvatavasti on tegemist madalhooajaga ja soovitus on tugevdada veebruari kuud kampaaniatega, näiteks kategooriapõhiste pakkumistega (-20% talvekaupadele, osta 2 ja kolmas tasuta)
Tulpdiagrammilt on näha, et Müük ei toetu ainult ühele tootele. TOP 5 toodet on käibelt peaaegu võrdsed ja annavad kokku vaid umbes 4,5% Tallinna käibest. Soovitus on mitte keskenduda kampaaniates ainult TOP 5-le, vaid juhtida kogu sortimenti ja kampaaniaid kategooria tasemel ning näiteks kasutada ristmüüki, et kasvatada keskmise tellimuse suurust (Klient ostab jalanõud → pakud sokke lisaks juurde)
Sektordiagrammilt on näha, et ligi 40% klientidest (713 kliendist 1 789-st) on lojaalsustasemeta ja me ei tea nende kohta piisavalt, mistõttu on neid raske sihipäraselt kampaaniatega kõnetada. Ettepanek on täiendada tasemeta klientide andmeid ja kutsuda nad lojaalsusprogammi pakkudes liitumiseks konkreetset hüve, nt liitumissoodustus -10%, sünnipäevasoodustus, eripakkumised.

## Juhtide kokkuvõte - Tallinn

- Käive: Tallinn tõi 2023–2024 kokku **1,09 M €** ja kasvas 2024. aastal **+11%** võrreldes 2023. aastaga. Tellimusi oli 3 801, keskmine tellimus 287 €.
- Tipp: detsember 2024 oli perioodi tugevaim kuu (**~64 K €, +40% vs 2023**), tõenäoliselt jõulumüügi tõttu.
- Madalseis: veebruar 2023 ja 2024 (**~30 K € ja ~31 K €**) ning mõlemal aastal jäävad alla keskmise kuukäibe (**~42 K €**).
- Tooted: TOP 5 annavad kokku **~49 K €**, mis on vaid **~4,5%** Tallinna käibest, ükski toode ei domineeri.
- Kliendid: **~40%** klientidest (713 kliendist 1 789-st) on lojaalsustasemeta.
- Soovitus: jätkata jõulueelse kampaaniaga ja varuda piisavalt kaupa, katta veebruari ja septembri madalseisud kategooriapõhiste kampaaniatega, juhtida sortimenti kategooria tasemel ning täiendada tasemeta klientide andmeid ja kutsuda nad lojaalsusprogrammi hüvedega.

## Teostatud analüüs
- Filtreerisin andmed Tallinnale (Power BI page-level filter) ja kasutasin Nädal 5 mudelit (sales, products, customers)
- Lisasin juhtide kokkuvõtte, vähemalt 2 annotatsiooni ja viitejoone ("Ja mis siis?" test).
- Tegin neli KPI kaarti: kogukäive, tellimuste arv (`DISTINCTCOUNT`), keskmine tellimus ja aastane kasv.

## Meeskonna koondvaade
- Koondlugu: [1 lause]
- Soovitus Annale: [1–2 lauset]
- Puuduvad andmed: [nt konkurentide andmed, logistikakulud]

## AI kasutamine
AI-d kasutasin õppetöö toetamiseks, sealhulgas DAX-lahenduste koostamise ning kontrollimise, Power BI visualiseeringute kujundamiseks.

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1pE191GXexfS0DLIuJLM5oUMHfjsYk_DR/edit?slide=id.p1#slide=id.p1)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-6)



