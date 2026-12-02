# Week 4 – SQL agregatsioon

## Nädala 4 eesmärk

- Grupeerid andmeid äriloogika järgi, kasutades GROUP BY lauseid
- Filtreerid grupeeritud tulemusi HAVING klausliga ja eristad seda WHERE-st
- Struktureerid keerulisi päringuid CTE-de ja window function'itega

## Mida ma tegin?

### Individuaalne

- NotebookLM märkmikku "DACA Õppematerjalid" lisatud 2 RAG faili juurde
- GROUP BY: müük kuude ja linnade kaupa, toodete arv kategooriate kaupa; agregaatfunktsioonid (COUNT, SUM, AVG, MIN, MAX).
- HAVING: kliendid üle 500 €, kategooriate müügianalüüs; WHERE filtreerib ridu enne grupeerimist, HAVING gruppe pärast.
- CTE ja window functions: kuu käibe kasv (LAG), kliendisegmendid (VIP / Aktiivne / Tavaline), TOP 3 toodet kategoorias.
- Failid: [`W4_GROUP_BY.sql`](W4_GROUP_BY.sql) , [`W4_Loengu_harjutused.sql`](W4_Loengu_harjutused.sql)

### Grupitöö (Sales Analytics team)

- Roll C: Inventuuristatistika
- Tooteid on 5 kategoorias. Esmapilgul 362 toodet, kuid 12 neist (3%) on duplikaadid, seega unikaalseid tooteid on 350.
- Kõige rohkem tooteid on meesteriietes (81) ja kõige vähem aksessuaarides (62). Jalanõud on kõige kallimad (keskmine hind 214,10 €) ja lasteriided kõige odavamad (85,30 €).
- Käibe liider on jalanõud (774 034,75 €, 26,6%), millele järgnevad meesteriided (749 798,72 €) ja naisteriided (686 464,24 €). Lasteriided on käibes viimased (305 844,45 €, 10,5%). Jalanõud ületavad meesteriided käibes, kuigi müüdi vähem ühikuid, sest ühiku keskmine hind on kõrgem (207 € vs 182 €).
- Müüdi kokku 18 379 ühikut. Kõige rohkem müüsid meesteriided (4121 ühikut ehk 22%) ja kõige vähem aksessuaarid (3231 ühikut ehk 18%).
- Keskmine müük toote kohta on kõigil kategooriatel peaaegu sama (50,88–54,21 ühikut), seega kategooriate vahe tuleb peamiselt toodete arvust.
- Igas kategoorias moodustab TOP 3 toodet vaid 5–7% kategooria müügist ja TOP 1 ning TOP 3 vahe on 1–8 ühikut. Ükski toode ei domineeri.
- Kõigil 12 duplikaadil oli müük 0, originaaltoodetel müük olemas. Kõiki 350 unikaalset toodet on vähemalt kord müüdud.

Päringud: [`W4_Grupitöö.sql`](W4_Grupitöö.sql)

## Mida ma õppisin?
- Kõik SELECT-is olevad veerud, mis EI OLE agregaatfunktsioonis, PEAVAD olema GROUP BY-s. 
- GROUP BY muudab üksikud read gruppideks ja agregaatfunktsioonid arvutavad iga grupi kohta kokkuvõtte. See on viis, kuidas muuta toornumbrid äriküsimuste vastusteks. 
- CTE (Common Table Expression) on SQL-i "Variant B" — sa annad igale vaheetapile nime ja kasutad seda järgmises sammus. Tulemus on loetavam ja debugitavam.
- Meeldetuletus: WHERE filtreerib read ja HAVING filtreerib gruppe
- Põhijäreldus: CTE-d muudavad keerulised päringud loetavaks, jagades loogika nimetatud sammudeks. Window Functions arvutavad väärtusi üle "akende" ilma ridu kollapseemata — see annab detailsema pildi kui GROUP BY. 
- SQL täitmise järjekord: FROM (millisest tabelist?) - WHERE (milliseid ridu jätta enne grupeerimist?) - GROUP BY (kuidas grupeerida?) -HAVING (milliseid GRUPPE jätta peale grupeerimist?) - SELECT (mida näidata?) - ORDER BY LIMIT (mitu rida?)

