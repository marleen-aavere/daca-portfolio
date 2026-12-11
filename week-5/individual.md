# Week 5 – Visualiseerimise disain

## Nädala 5 eesmärk

- Valid õige diagrammitüübi iga äriküsimuse jaoks (joon-, tulp-, sektor-, hajuvusdiagramm, KPI kaart)
- Kavandad dashboard'i paigutuse, mis järgib visuaalset hierarhiat ja Z/F-mustrit
- Planeerid filtrite ja interaktiivsuse loogika, mis muudab staatilise dashboard'i dünaamiliseks

## Mida ma tegin?

### Individuaalne

- NotebookLM märkmikku "DACA Õppematerjalid" lisatud 2 RAG faili juurde, mille abil ühendasin Power BI ja Supabase omavahel (PostgreSQL connector)
- Power BI's kontrollisin andmete õigsust Data View's ja veergude tüüpe (Data type: Date, Decimal Number jne)
- 3 esimest diagrammi Power BI's: joondiagramm (müügitrendid: kas me kasvame?), tulpdiagramm (top tooted: mis tooted müüvad?), sektordiagramm (müük linnade kaupa: kust tulevad kliendid?) ja lisasin 2 slicerit (asukoht ja kuupäev) [`W5_dashboard.png`](images/W5_dashboard.png)
- Puhastasin customers tabeli Supabase'is [`W5_Tabelite_puhastamine.sql`](W5_Tabelite_puhastamine.sql)
- Õppisin diagrammitüüpe: kuidas valida õige graafik õigele küsimusele (5 tüüpi); dashboard'i disaini: kuidas paigutada elemendid nii, et silm liiguks õigesse kohta; filtrite ja interaktiivsuse loogikat: kuidas muuta üks dashboard mitmeks vaateks; kuidas kujundada terviklik investori dashboard'i kavand
- Viis diagrammitüüpi

| Tüüp | Millal kasutada | Millal MITTE kasutada | UrbanStyle näide |
|------|-----------------|-----------------------|------------------|
| **Joondiagramm** (line chart) | Trend ajas (kuud, kvartid) | Kategooriate võrdlus, alla 3 andmepunkti | Igakuine käive 2024 |
| **Tulpdiagramm** (bar chart) | Kategooriate võrdlus, ranking | Ajatrend, üle 15 kategooria | TOP 5 toodet käibe järgi |
| **Sektordiagramm** (pie chart) | Osad tervikust, max 5-6 osa | Üle 6 kategooria, sarnased suurused | Müük linnade lõikes (Tallinn, Tartu, Pärnu, Online) |
| **Hajuvusdiagramm** (scatter plot) | Kahe muutuja seos | Alla 20 punkti, ajatrend | Reklaamikulud vs müügitulu |
| **KPI kaart** (metric card) | Üks kriitiline number kontekstiga | Ilma võrdluseta, number üksi ei ütle midagi | Kogukäive €305K (+15%) |

- Dashboard'i anatoomia: pealkiri, KPI kaardid, peadiagramm, tugigraafikud ja filtrid
- Z-muster (dashboard-i skanneerimine) ja F-muster (teksti lugemine)
- Filtrite tüübid

| Filtritüüp | Mida teeb | Näide | Tööriist |
|------------|-----------|-------|----------|
| **Slicer / Dropdown** | Kasutaja valib väärtuse loendist | [ Tallinn ▼ ] | Power BI: Slicer visual, Plotly: `st.selectbox` |
| **Kuupäevavahemik** (date range) | Kasutaja valib ajaperioodi | [01.01.2024] — [31.12.2024] | Power BI: Date slicer, Plotly: `st.date_input` |
| **Cross-filter** | Klikk ühel diagrammil filtreerib teisi | Klikk "Tallinn" sektordiagrammil → käivetrend näitab ainult Tallinna | Power BI: automaatne, Plotly: callback |
| **Drill-down** | Klikk avab detailsema taseme | Klikk "Q4" → näed oktoober, november, detsember eraldi | Power BI: drill-down, Plotly: manuaalne |

### Grupitöö (Sales Analytics team)

- Roll D: Investor Dashboard (koondvaade)
- Fookus: A+B+C peamised leiud ühel slaidil
- Peamine küsimus: Kas UrbanStyle on investeerimisvääriline?
- Trend. Kuine müügitulu on kasvanud umbes 80 000 EUR-ilt (jaan. 2023) rekordini ~171 000 EUR (dets. 2024). Aastakasv 2024 vs 2023 on +19% (1,23 M → 1,47 M EUR).
- Hooajalisus. Tipud on suvekuudel ja detsembris, nõrgim kuu on iga aasta jaanuar.
- Kanalid: pood on kolme kaupluse (Tallinn, Tartu, Pärnu) summa. Tallinn üksi (1,09 M) on veidi suurem kui online (1,01 M).
- Kasvu allikas. Kasv tuli tehingute arvu kasvust, mitte suuremast ostukorvist:

| Näitaja | 2023 | 2024 | Muutus |
|---|---|---|---|
| Müügitulu | 1 234 759 EUR | 1 470 358 EUR | +19,1% |
| Tehinguid | 4 274 | 5 137 | +20,2% |
| Unikaalseid kliente | 1 755 | 2 113 | +20,4% |
| Keskmine tellimus (AOV) | 288,90 EUR | 286,23 EUR | -0,9% |

| Näitaja | Väärtus |
|---|---|
| Kogutulu | 2,90 M EUR |
| Aktiivsed kliendid | 2 551 |
| Keskmine tellimus (AOV) | 287,56 EUR |
| Kasv 2024 vs 2023 | +19,1% (1,23 M → 1,47 M EUR) |

- Soovitus investorile: kasvatada online-müüki, mis on juba Tallinna poega peaaegu samal tasemel, ja toetada Tartu ning Pärnu kasvu. Samuti, saada kõik registreerunud kliendid ostma.

Päringud: [`W5_Grupitöö.sql`](W5_Grupitöö.sql); [`rollD_investori_koondvaade.png`](images/rollD_investori_koondvaade.png); [`rollD_dashboard.png`](images/rollD_dashboard.png)

## Mida ma õppisin?
- Power BI funktsioone 
- Trend = joon, võrdlus = tulp, osa tervikust = sektor, üks number = KPI kaart
- Power BI superpower on slicer: interaktiivne filter
- Knaflic (Ch 5) sõnastab lihtsa reegli: Mõtle äriküsimusele, mitte andmetele
- Vähem on rohkem (data ink ratio): iga piksel ekraanil peab kandma informatsiooni, kõik muu on müra
- Dashboard pole graafikute kogu, vaid hoolikalt disainitud infosüsteem
- Gestalt'i printsiibid (lähedus, sarnasus)
- Cross-filtering on dashboard'i kõige võimsam interaktiivsuse funktsioon ehk kui klikid ühel diagrammil, siis kõik teised diagrammid filtreerivad end vastavalt
