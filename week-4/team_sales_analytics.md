# UrbanStyle – SQL agregatsioon (Nädal 4)

## Meeskond

| Grupi liige | Roll | Analüüsi teema |
|-------------|------|----------------|
| Sigrid Nieländer | Roll A | Müügi koondandmed |
| Maarja Valmas | Roll B | Kliendigruppide analüüs |
| Marleen Aavere | Roll C | Inventuuristatistika |
| Marje Piirisild | Roll D | Turunduskampaaniate ROI |

## Ülevaade

Analüüsisin tootekategooriaid, laoseisu ning müüdud vs laos suhteid, et leida probleemsed kategooriad.

## Failid

| Fail | Sisu |
| --- | --- |
| [`W4_Grupitöö.sql`](W4_Grupitöö.sql) | Roll C päringud koos tulemustega |
| [`rollC_kategooriad.png`](images/rollC_kategooriad.png) | Tootekategooriate koondandmed - ülevaade kategooriate kaupa |
| [`rollC_müüdudvslaos.png`](images/rollC_müüdudvslaos.png) | Müüdud vs laos |
| [`rollC_kategooria_sees_järjestus`](images/rollC_kategooria_sees_järjestus.png) | Toodete järjestus kategooria sees |
| [`rollC_lisaülesanne.png`](images/rollC_lisaülesanne.png) | TOP 3 toodet igas kategoorias ja müügi jaotus |

## Peamised leiud - Roll C: Inventuuristatistika

- Tooteid on 5 kategoorias. Esmapilgul 362 toodet, kuid 12 neist (3%) on duplikaadid, seega unikaalseid tooteid on 350.
- Kõige rohkem tooteid on meesteriietes (81) ja kõige vähem aksessuaarides (62). Jalanõud on kõige kallimad (keskmine hind 214,10 €) ja lasteriided kõige odavamad (85,30 €).
- Müüdi kokku 18 379 ühikut. Kõige rohkem müüsid meesteriided (4121 ühikut ehk 22%) ja kõige vähem aksessuaarid (3231 ühikut ehk 18%).
- Keskmine müük toote kohta on kõigil kategooriatel peaaegu sama (50,88–54,21 ühikut), seega kategooriate vahe tuleb peamiselt toodete arvust.
- Igas kategoorias moodustab TOP 3 toodet vaid 5–7% kategooria müügist ja TOP 1 ning TOP 3 vahe on 1–8 ühikut. Müük on laiali ja ükski toode ei domineeri.
- Kõigil 12 duplikaadil oli müük 0, originaaltoodetel müük olemas. Kõiki 350 unikaalset toodet on vähemalt kord müüdud.

## Teostatud analüüs
- Tegin tootekategooriate ülevaate: GROUP BY category, toodete arv, keskmine, minimaalne ja maksimaalne hind.
- Ühendasin products ja sales tabelid, rühmitasin kategooria järgi, summeerisin müüdud koguse ja arvutasin keskmise müügi toote kohta. HAVING-iga filtreerisin kategooriad müügimahu piiri järgi.
- Järjestasin tooted hinna järgi kategooria sees window function'iga (ROW_NUMBER() OVER (PARTITION BY category ORDER BY retail_price DESC)).
- Lisaülesandena leidsin CTE ja ROW_NUMBER() abil igas kategoorias TOP 3 enimmüüdud toodet ning arvutasin nende osakaalu kategooria müügist.
- Kui järjestuses oli sama nime ja hinnaga ridu, kontrollisin neid eraldi päringuga (LEFT JOIN + GROUP BY) ja tuvastasin 12 duplikaati.

## Soovitused
Eemaldada duplikaadid products tabelist või filtreerida need päringutes välja (nt product_id < 1351) ning lisada unikaalsuse kontroll, et sama toodet ei saaks topelt sisestada. Kuna ükski toode ei domineeri, jälgida laoseisu kogu kategooria tasandil, mitte üksikute toodete põhjal. Uurida, kas aksessuaaride väiksem müük tuleneb väiksemast sortimendist (62 toodet).

## AI kasutamine
Kasutasin Claude'i `products` ja `sales` ühendamise päringu ning edasijõudnute taseme TOP 3 päringu (kaks CTE-d + `ROW_NUMBER()`) koostamisel. AI aitas märgata, et järjestuses olid sama nime ja hinnaga read, ja tegi kontrollpäringud, mille abil tuvastasin 12 duplikaati ning müügitabelis tagastused. Käivitasin ja kontrollisin kõik päringud ise Supabase'is.

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: https://docs.google.com/presentation/d/1YkMrbr_aHex9dxeDiMldX2Ad01wRYJSndMyFpmRTV18/edit?slide=id.p1#slide=id.p1
- Meeskonna Github: https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-4