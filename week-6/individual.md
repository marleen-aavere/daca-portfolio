# Week 6 – Visualiseerimise andmed

## Nädala eesmärk

- Lisada diagrammidele annotatsioonid, mis selgitavad andmete tähendust
- Kirjutada andmelugusid (data story), mis muudavad numbrid veenvaks narratiiviks
- Kohandada sama andmestikku erinevatele sihtrühmadele (CEO, IT, turundus, operatsioonid)

## Mida ma tegin?

### Individuaalne

- Lisasin NotebookLM-i 2 uut RAG faili
- Kirjutasin eelmise nädala investori dashboard'i joondiagrammile "Müügitulu kuude ja aastate lõikes (EUR)" kaks alapealkirja CEO [`W6_CEO_dashboard.png`](images/W6_CEO_dashboard.png) ja Operations vaatele [`W6_Operations_dashboard.png`](images/W6_Operations_dashboard.png)
- Täiendasin eelmisel nädalal loodud dashboardi (harjutused: Viimistlemine ja Avaldamine): 
1) Lisasin viitejooned joondiagrammile ja annotatsioonid kõikidele diagrammidele.  [`Urbanstyle_müügitrendid_lisa.png`](images/Urbanstyle_müügitrendid_lisa.png), [`Top10_toodet.png`](images/Top10_toodet.png), [`Müügi_jaotus.png`](images/Müügi_jaotus.png)
2) Lisasin 3 KPI kaarti ja vormindasin tingimuslikult. Lisaks, seadistasin Edit Interactions'iga nii, et KPI-d ei filtreeru diagrammil klõpsates, aga diagrammid filtreerivad üksteist. [`KPId.png`](images/KPId.png)
**Märkus**: annotatsioonid on arvutatud andmetest ja õpetaja näidisnumbrid (Target 30K/kuu, Denim Jacket 28%, Tartu −5%) ei vastanud andmetele, seega tegin muudatused vastavalt tulemsustest.
3) DAX: lõin veeru Revenue Category (High/Standard/Low Value) ning mõõdikud Total Revenue, YoY Growth ja Average Order Value. Lisasin ka Revenue Category sektordiagrammi. [`revenue_category.png`](images/revenue_category.png), [`Total_revenue.png`](images/Total_revenue.png), [`YoY_Growth.png`](images/YoY_Growth.png), [`Average_order_value.png`](images/Average_order_value.png), [`Revenue_category_diagramm.png`](images/Revenue_category_diagramm.png)
4) Mobiilivaade: KPI-d üleval, diagrammid täislaiuses, slicer dropdown'ina. [`Mobiilivaade.png`](images/Mobiilivaade.png)
5) Valmis dashboard screenshot-ina ja PDF-ina: [`Dashboard_lisa.png`](images/Dashboard_lisa.png) ja [`Urbanstyle_dashboard_export.pdf`](Urbanstyle_dashboard_export.pdf)

- Tegin materjali "Andmelugu ja karjääriskill" neli harjutust oma Week 5 investori dashboard'i andmetega:

1) **Story arc**
- Setup: UrbanStyle.Ltd müüb moodi e-poes ning kauplustes Tallinnas, Tartus ja Pärnus. Investor tahab teada, kas ettevõte on investeerimisväärne
- Conflict: Müük kasvab, aga pole selge, kust kasv tuleb (klientide arvust või suuremast ostukorvist) ja kas see on jätkusuutlik
- Data: Müügitulu kasvas 2024. aastal 19,1% (1,23 M → 1,47 M EUR), detsembris rekordini ~171K EUR. Tehinguid oli 20,2% rohkem (4 274 → 5 137), aga keskmine tellimus langes 288,90 → 286,23 EUR (-0,9%). Online (1,01 M) on peaaegu Tallinna poe (1,09 M) tasemel
- Resolution: Kasv tuleb tehingute ja klientide arvu kasvust, mitte suuremast ostukorvist. Online on juba peaaegu sama tugev kui suurim pood. Tipud on suvel ja detsembris, nõrgim kuu on jaanuar.
- Action: Kasvatada online-müüki, toetada Tartu ja Pärnu kasvu ning saada kõik registreerunud kliendid ostma

2) **"So what?" test kolmele graafikule**

| | Müügitulu kuude lõikes | Müügikanalid | Müük kaupluste lõikes |
|---|---|---|---|
| Number | Detsember 2024 ~171K EUR (rekord) | Pood 1,90 M vs online 1,01 M | Tallinn 1,09 M, online 1,01 M, Tartu ~0,5 M, Pärnu ~0,3 M |
| Kontekst | Aastakasv +19%, jaanuar 2023 oli ~80K EUR | Pood = kolme kaupluse summa, online ~35% müügist | Tallinn + online ≈ 72% müügist |
| Järeldus | Kasv on püsiv, tipud suvel ja detsembris | Online on üksi peaaegu Tallinna poe tasemel | Müük on koondunud kahte kohta, Tartu ja Pärnu jäävad maha |
| Tegevus | Planeeri kampaaniad ja varud tippudeks | Suuna investeering online-müüki | Toeta Tartu ja Pärnu kasvu |
| Uus pealkiri | Müügitulu kasvas 2024. aastal 19% ja jõudis detsembris rekordini (~171K EUR) | Pood toob 65% müügist, aga online on juba peaaegu Tallinna poe tasemel | Tallinn ja online toovad ~72% müügist – Tartu ja Pärnu jäävad maha |

3) **Executive summary Kristile**

- **Peamine leid:** UrbanStyle'i kasv tuleb uutest klientidest, mitte suuremast ostukorvist, ja online on juba peaaegu Tallinna poe tasemel
- **Tõendus:** Tehinguid on 20,2% ja unikaalseid kliente 20,4% rohkem, aga keskmine tellimus langes 0,9%. Online müüs 1,01 M EUR, Tallinna pood 1,09 M EUR
- **Soovitus:** Suuna järgmise 6 kuu jooksul turunduseelarve online-müügi kasvatamisse ja Tartu ning Pärnu toetamisse

4) **Ümberdisain Liisi vaatenurgast** (algne graafik: müügitulu kuude ja aastate lõikes)

| Aspekt | Algne (strateegiline) | Ümberdisain (operatiivne) |
| --- | --- | --- |
| Pealkiri | Müük kaupluste lõikes (EUR) | Tartu ja Pärnu müük on Tallinnast ja online'ist kordades väiksem |
| Graafiku tüüp | Tulpdiagramm, samavärvilised tulbad | Sorteeritud tulpdiagramm andmesiltidega, Tartu ja Pärnu esile tõstetud aktsentvärviga, Tallinn ja online hallid, callout "Tartu + Pärnu ~0,8 M EUR" |
| Detailsuse tase | Kogusummad | Kuupäeva ja asukoha slicer + cross-filter: klikk kauplusel näitab selle kuist trendi |
| Peamine sõnum | Tallinn 1,1 M, online 1,0 M, Tartu 0,5 M, Pärnu 0,3 M | Tartu ja Pärnu kokku ~0,8 M EUR, nad vajavad tähelepanu |
| Tegevus | Toeta Tartu ja Pärnu kasvu | Võrdle Tartu ja Pärnu kuist müüki Tallinnaga, leia kuud, kus nad enim maha jäävad, ja kontrolli nende kampaaniate ja tellimuste katvust |

Algne: [`algne_diagramm.png`](images/algne_diagramm.png)
Ümberdisain: [`ümberdisain.png`](images/ümberdisain.png)
Slicerid töötavad: [`slicer_Pärnu.png`](images/slicer_Pärnu.png), [`slicer_Tartu.png`](images/slicer_Tartu.png)

### Grupitöö (Sales Analytics team)

- Roll A: Tallinna kaupluse andmelugu ja interaktiivne dashboard

- **Andmelugu**: Tallinn on UrbanStyle'i peakontor ja suurim kauplus, mis tõi 2023-2024 1,09M € käivet 3 801 tellimusest ning kasvas 2024. aastal +11% võrreldes 2023-ga. Kasv ei ole aga ühtlane: detsember 2024 tõusis ~64K €-ni (~+40% vs 2023), samas kui veebruaris langes käive ~30K €-ni ja septembris tuli mõlemal aastal tugev langus. Müük ei toetu ühele tootele, sest TOP 5 toote käive on peaaegu võrdne (9,3K–10,5K €), ning ligi 40% klientidest pole lojaalsustaset määratud, mistõttu on neid raske sihitult kampaaniatega kõnetada. Soovitame valmistada jõulukampaania ette novembriks, katta veebruari ja septembri madalseisud eraldi kampaaniatega, täiendada tasemeta klientide andmeid ja kutsuda nad lojaalsusprogrammi.

- **Juhtide kokkuvõte – Tallinn**
1) Käive: 1,09M €, 3 801 tellimust, keskmine tellimus 287,31 €; kasv +11% vs 2023.
2) Tipp: detsember 2024 oli tugevaim kuu (~64K €, ~+40% vs 2023), tõenäoliselt jõulumüük.
3) Madalseisud: veebruar 2023 (~30K €) ja september mõlemal aastal, hooajalised langused; keskmine kuukäive on ~42K €.
4) Tooted: TOP 5 toote käive on 9,3K–10,5K €, ükski toode ei domineeri.
5) Kliendid: lojaalsustasemete järgi on määramata 39,8%, hõbe 22,6%, kuld 19,9% ja pronks 17,6% klientidest.
6) Soovitus: planeeri jõulukampaania novembriks, lisa talve- ja sügiskampaaniad, täienda tasemeta klientide andmeid ja kutsu nad lojaalsusprogrammi.

## Mida ma õppisin?

- Annotatsioonide tüübid:

| Tüüp | Mida teeb | Näide |
|------|-----------|-------|
| Pealkiri | Ütleb, mis on graafiku teema | "UrbanStyle'i kuine käive 2024" |
| Alapealkiri | Lisab konteksti või põhijärelduse | "Kasv +15% – jõulukampaania mõjul" |
| Teljemärgised | Selgitab, mida teljed näitavad | "Käive (EUR)", "Kuud" |
| Andmesildid | Konkreetne väärtus graafikul | "€35,200" tipppunktis |
| Viitejooned | Eesmärk, keskmine, piir | "Eesmärk: €30,000/kuu" |
| Nooled ja callout'id | Juhivad pilku olulisele kohale | "Black Friday efekt" |
| Värvikodeerimine | Eristab kategooriaid, rõhutab | Roheline = kasv, punane = langus |

**Alati:** pealkiri, teljemärgised, legend. Ülejäänud ainult olulistele punktidele, sest liiga palju annotatsioone tekitab "clutter'it".

- Andmelugude jutustamine: annotatsioonid ja viitejooned muudavad numbrid arusaadavaks looks, mitte ainult graafikuks
- Tingimuslik vormindamine: värvid ja andmeribad aitavad probleemkohad kiiresti esile tuua
- DAX-i alused: vahe arvutusliku veeru (Calculated Column) ja mõõdiku (Measure) vahel ning kuidas neid luua (Revenue Category, Total Revenue, YoY Growth, AOV)
- Õppisin kontrollima tulemuste mõistlikkust (nt YoY kasvu viga, mille põhjus oli poolik aasta 2026 andmetes)
- Interaktsioonide haldamine: Edit Interactions, et KPI-d näitaksid alati kogu ettevõtet.
- Mobiilivaade:*dashboardi kohandamine telefoni jaoks
- Data storytelling:
1) Story arc (5 osa): Setup (taust) → Conflict (probleem) → Data (andmed) → Resolution (lahendus) → Action (tegevus). Alusta alati kontekstist, mitte numbritest
2) "So what?" test: iga number peab läbima neli sammu

| Samm | Näide |
|------|-------|
| Number | Käive oli 305 000 EUR |
| Kontekst | +23% võrreldes eelmise aastaga |
| Järeldus | Kasvu vedas Q4 jõuluhooaeg |
| Tegevus | Alusta Q4 kampaaniatega 2 kuud varem |

3) Publiku disain:

| | CEO (Kristi) | Turundus (Anna) | Operatsioonid (Liis) |
|---|---|---|---|
| Küsimus | Kas kasv on jätkusuutlik? | Millised kanalid töötavad? | Mis on valesti, mida teha? |
| Graafikud | KPI kaardid, trendijoon | Kampaaniate tulpdiagramm, funnel | Laoseisude tabel, alert'id |
| Ajahorisont | Aasta, trendid | Kuu, kampaaniad | Nädal, reaalajas |
| Soovitus | "Investeeri X-i" | "Suurenda Y eelarvet" | "Täienda Z homme" |

- Progressive disclosure: ülevaade (3 KPI-d, 30 s) → detailid (trend + annotatsioonid) → toorandmed
- Parim lahendus on **üks dashboard erinevate lehtedega** (Executive / Marketing / Operations), mitte kolm eraldi dashboard'i
- Dashboard on valmis siis, kui ta veenab kedagi midagi tegema, mitte siis, kui graafikud on ilusad

## Kasutatud tehnoloogiad
- Power BI Desktop
- Supabase (PostgreSQL)
- DAX (YoY Growth, Revenue Category)