# UrbanStyle – SQL agregatsioon (Nädal 4)

## Meeskond

| Grupi liige | Roll | Analüüsi teema |
|-------------|------|----------------|
| Sigrid Nieländer | Roll A | Müügi koondandmed |
| Maarja Valmas | Roll B | Kliendigruppide analüüs |
| Marleen Aavere | Roll C | Inventuuristatistika |
| Marje Piirisild | Roll D | Turunduskampaaniate ROI |

## Ülevaade

Analüüsisin tootekategooriaid, laoseisu ning müüdud vs laos suhteid, et leida probleemsed kategooriad. Samuti koostasin ka grupitöö read.me ja lisasin Githubi.

## Failid

| Fail | Sisu |
| --- | --- |
| [`W4_Grupitöö.sql`](W4_Grupitöö.sql) | Roll C päringud koos tulemustega |
| [`rollC_kategooriad.png`](images/rollC_kategooriad.png) | Tootekategooriate koondandmed - ülevaade kategooriate kaupa |
| [`rollC_müüdudvslaos.png`](images/rollC_müüdudvslaos.png) | Müüdud vs laos |
| [`rollC_kategooria_sees_järjestus`](images/rollC_kategooria_sees_järjestus.png) | Toodete järjestus kategooria sees |
| [`rollC_lisaülesanne.png`](images/rollC_lisaülesanne.png) | TOP 3 toodet igas kategoorias ja müügi jaotus |
| [`rollC_käive.png`](images/rollC_käive.png) | Käive kogu perioodi ulatuses kategooria kaupa |

## Peamised leiud - Roll C: Inventuuristatistika

- 12 toodet 362-st (3%) on duplikaadid (sama nimi ja hind, product_id 1351–1362). Unikaalseid tooteid on 350: meesteriided 81, jalanõud 71, lasteriided 68, naisteriided 68 ja aksessuaarid 62.
- Kõiki 350 unikaalset toodet on vähemalt kord müüdud. Esialgsed "müümata tooted" olid duplikaadid, mille müük oli 0.
- Müüdi kokku 18 379 ühikut. Enim müüsid meesteriided (4 121 ühikut) ja vähim aksessuaarid (3 231 ühikut).
- Käibe liider on jalanõud (774 034,75 €, 26,6%), millele järgnevad meesteriided (749 798,72 €) ja naisteriided (686 464,24 €). Lasteriided on käibes viimased (305 844,45 €, 10,5%). Jalanõud ületavad meesteriided käibes, kuigi müüdi vähem ühikuid, sest ühiku keskmine hind on kõrgem (207 € vs 182 €).

| Kategooria | Müügiga tooteid | Müüdud ühikut | Ühikute osakaal | Keskmine müük toote kohta | Käive (€) | Käibe osakaal |
|---|---|---|---|---|---|---|
| Meesteriided | 81 | 4 121 | 22,4% | 50,88 | 749 798,72 | 25,8% |
| Jalanõud | 71 | 3 737 | 20,3% | 52,63 | 774 034,75 | 26,6% |
| Lasteriided | 68 | 3 686 | 20,1% | 54,21 | 305 844,45 | 10,5% |
| Naisteriided | 68 | 3 604 | 19,6% | 53,00 | 686 464,24 | 23,6% |
| Aksessuaarid | 62 | 3 231 | 17,6% | 52,11 | 393 035,82 | 13,5% |
| **Kokku** | **350** | **18 379** | **100%** | | **2 909 177,98** | **100%** |

- Keskmine müük toote kohta on kõigil kategooriatel üsna ühtlane (50,88–54,21 ühikut), seega kategooriate vahed tulevad peamiselt toodete arvust.
- Igas kategoorias moodustab TOP 3 toodet vaid 5–7% kategooria müügist ja TOP 1 ning TOP 3 vahe on 1–12 ühikut. Enimmüüdud toode on jalanõude "Moodne seemisnahkne oxfordid" (83 ühikut). Ükski toode ei domineeri.

| Kategooria | Koht | Toode | Müüdud (ühikut) | Osakaal kategooria müügist |
|---|---|---|---|---|
| Aksessuaarid | 1 | Stiilne puust müts | 78 | 2,41% |
| Aksessuaarid | 2 | Praktiline nahkne sõrmus | 75 | 2,32% |
| Aksessuaarid | 3 | Moodne keraamiline sall | 70 | 2,17% |
| Jalanõud | 1 | Moodne seemisnahkne oxfordid | 83 | 2,22% |
| Jalanõud | 2 | Õhuline sünteetiline kõrge kontsaga kingad | 79 | 2,11% |
| Jalanõud | 3 | Minimalistlik seemisnahkne chelsea botased | 71 | 1,90% |
| Lasteriided | 1 | Minimalistlik villane pühapäevakleit | 81 | 2,20% |
| Lasteriided | 2 | Luksuslik softshell komplekt | 80 | 2,17% |
| Lasteriided | 3 | Vintage villane püksid | 73 | 1,98% |
| Meesteriided | 1 | Elegantne flanellne cargo püksid | 73 | 1,77% |
| Meesteriided | 2 | Luksuslik puuvillane linane särk | 73 | 1,77% |
| Meesteriided | 3 | Praktiline puuvillane ülikond | 72 | 1,75% |
| Naisteriided | 1 | Sportlik siidine cargo püksid | 77 | 2,14% |
| Naisteriided | 2 | Soe džersii cargo püksid | 74 | 2,05% |
| Naisteriided | 3 | Minimalistlik džersii chino püksid | 72 | 2,00% |

## Teostatud analüüs
- Tegin kategooriate ülevaate (GROUP BY, COUNT, AVG, MIN, MAX).
- Ühendasin products ja sales, summeerisin müüdud koguse, arvutasin käibe total_price järgi ja kasutasin HAVING filtrit.
- Järjestasin tooted hinna järgi kategooria sees (ROW_NUMBER() OVER PARTITION BY). Märkasin järjestikuseid ridu sama nime ja hinnaga ning kontrollisin neid LEFT JOIN + GROUP BY päringuga.
- Lisaülesandena leidsin TOP 3 enimmüüdud toodet igas kategoorias (CTE + ROW_NUMBER()) ja nende osakaalu kategooria müügist, duplikaadid välja filtreeritud.
- Lisaleiuna arvutasin kategooriate käibe ja osakaalu kogukäibest (2 909 177,98 €).

## Soovitused
Eemaldada duplikaadid products tabelist või filtreerida need päringutes välja (product_id < 1351) ja lisada unikaalsuse kontroll. Prioritiseerida laoseisu ja turundust jalanõudele ja meesteriietele, sest need annavad üle poole käibest (52%). Kaaluda lasteriiete hinnapoliitikat (müügimaht korralik, käive väike). Kuna ükski toode ei domineeri, jälgida laoseisu kogu kategooria tasandil, mitte üksikute toodete põhjal.

## AI kasutamine
Kasutasin Claude'i edasijõudnute taseme TOP 3 päringu (kaks CTE-d + `ROW_NUMBER()`) koostamisel. AI aitas märgata, et järjestuses olid sama nime ja hinnaga read ja tegi kontrollpäringud, mille abil tuvastasin 12 duplikaati. Samuti, soovitas AI mul uurida käivet vastavalt kategooriale kogu perioodi ulatuses ning koostas mulle ise päringu. Käivitasin ja kontrollisin kõik päringud ise Supabase'is.

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1YkMrbr_aHex9dxeDiMldX2Ad01wRYJSndMyFpmRTV18/edit?slide=id.p1#slide=id.p1)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-4)