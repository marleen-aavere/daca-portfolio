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
- Tugevaim kuu on **detsember 2024** (~64K €, ~+40% vs 2023), madalaim **veebruar 2023** (~30K €). Keskmine kuukäive on ~42K €. Septembris on mõlemal aastal selge langus.
- TOP 5 toote käive jääb vahemikku 9,3K–10,5K €, seega ükski toode ei domineeri.
- Lojaalsustasemete järgi on kliente kokku 1 789, neist ~40% on tase määramata.

| Toode (TOP 5 käibe järgi) | Käive (€) |
|---|---|
| Praktiline džersii seelik | ~10,5K |
| Õhuline sünteetiline kõrge kontsaga kingad | ~10,5K |
| Vintage tweed kampsun | ~9,7K |
| Minimalistlik džersii polo särk | ~9,4K |
| Boheemlaslik puuvillane tuulejope | ~9,3K |

| Lojaalsustase | Kliente | Osakaal |
|---|---|---|
| määramata | 713 | 39,8% |
| hõbe | 405 | 22,6% |
| kuld | 356 | 19,9% |
| pronks | 315 | 17,6% |

- Annotatsioonid:
1) "Madalaim müügitulu. Veebr 2023: ~30K €. Talvine madalseis, planeeri talvekampaania", 
2) "Kõrgeim müügitulu. Dets 2024: ~64K € (+40% vs 2023). Jõulumüük, varu ette"
- Viitejoon: keskmine kuukäive 42K €

# Andmelugu

Tallinn on UrbanStyle'i peakontor ja suurim kauplus, mis tõi 2023-2024 1,09M € käivet 3 801 tellimusest ning kasvas 2024. aastal +11% võrreldes 2023-ga. Kasv ei ole aga ühtlane: detsember 2024 tõusis ~64K €-ni (~+40% vs 2023), samas kui veebruaris langes käive ~30K €-ni ja septembris tuli mõlemal aastal tugev langus. Müük ei toetu ühele tootele, sest TOP 5 toote käive on peaaegu võrdne (9,3K–10,5K €), ning ligi 40% klientidest pole lojaalsustaset määratud, mistõttu on neid raske sihitult kampaaniatega kõnetada. Soovitame valmistada jõulukampaania ette novembriks, katta veebruari ja septembri madalseisud eraldi kampaaniatega, täiendada tasemeta klientide andmeid ning kutsuda lojaalsustasemeta kliendid lojaalsusprogrammi.

# Juhtide kokkuvõte – Tallinn

- Käive: 1,09M €, 3 801 tellimust, keskmine tellimus 287,31 €; kasv +11% vs 2023.
- Tipp: detsember 2024 oli tugevaim kuu (~64K €, ~+40% vs 2023), tõenäoliselt jõulumüük.
- Madalseisud: veebruar 2023 (~30K €) ja september mõlemal aastal, hooajalised langused; keskmine kuukäive on ~42K €.
- Tooted: TOP 5 toote käive on 9,3K–10,5K €, ükski toode ei domineeri.
- Kliendid: lojaalsustasemete järgi on määramata 39,8%, hõbe 22,6%, kuld 19,9% ja pronks 17,6% klientidest.
- Soovitus: planeeri jõulukampaania novembriks, lisa talve- ja sügiskampaaniad, täienda tasemeta klientide andmeid ja kutsu nad lojaalsusprogrammi.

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



