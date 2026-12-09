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
- Puhastasin products ja customers tabelid Supabase'is [`W5_Tabelite_puhastamine.sql`](W5_Tabelite_puhastamine.sql)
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

Päringud: [`W5_Grupitöö.sql`](W5_Grupitöö.sql)

## Mida ma õppisin?
- Power BI funktsioone 
- Trend = joon, võrdlus = tulp, osa tervikust = sektor, üks number = KPI kaart
- Power BI superpower on slicer: interaktiivne filter
- Knaflic (Ch 5) sõnastab lihtsa reegli: Mõtle äriküsimusele, mitte andmetele
- Vähem on rohkem (data ink ratio): iga piksel ekraanil peab kandma informatsiooni, kõik muu on müra
- Dashboard pole graafikute kogu, vaid hoolikalt disainitud infosüsteem
- Gestalt'i printsiibid (lähedus, sarnasus)
- Cross-filtering on dashboard'i kõige võimsam interaktiivsuse funktsioon ehk kui klikid ühel diagrammil, siis kõik teised diagrammid filtreerivad end vastavalt
