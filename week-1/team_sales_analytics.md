# Nädal 1 – Meeskonnatöö kokkuvõte (Sales Analytics)

## Meeskond

| Nimi | Roll (Nädal 1) |
|---|---|
| Marje Piirisild | A: Müügitehingud |
| Sigrid Nieländer | B: Kliendiandmed |
| Maarja Valmas | C: Tooteandmed |
| Marleen Aavere | D: Müügikanalid |

## Minu panus

- Analüüsisin UrbanStyle müügiandmete tabelit SQL päringute abil, uurides müügikanaleid, asukohti ja makseviise.
- Tuvastasin korduvad müügitehingud ja puuduvad asukohad.
- Hindasin leitud probleemide võimalikku mõju andmete usaldusväärsusele.

## Tulemused

- **2 müügikanalit:** online ja pood
- **4 asukohta:** Tallinn, Tartu, Pärnu ja NULL väärtusega read
- **3 makseviisi:** sularaha, kaart ja järelmaks
- **5204 tehingut ilma asukohata**

### Tehingute arv kanalite lõikes

| Kanal | Duplikaatidega | Ilma duplikaatideta |
|---|---:|---:|
| Pood | 10 030 | 6656 |
| Veeb | 5204 | 3462 |

### Tehingud kokku iga kaupluse kohta

| Kauplus | Duplikaatidega | Ilma duplikaatideta |
|---|---:|---:|
| Tallinn | 5704 | 3801 |
| Tartu | 2708 | 1791 |
| Pärnu | 1618 | 1058 |

## Failid

| Fail | Sisu |
| --- | --- |
| [`W1_Grupitöö.sql`](W1_Grupitöö.sql) | Roll D päringud koos tulemustega |
| [`rollD_müügikanalid_asukohad_makseviisid.png`](images/rollD_müügikanalid_asukohad_makseviisid.png) | Millised müügikanalid, asukohad ja makseviisid on? |
| [`rollD_müügikanalid.png`](images/rollD_müügikanalid.png) | Milliseid müügikanaleid UrbanStyle kasutab? |
| [`rollD_asukohad.png`](images/rollD_asukohad.png) | Kus asuvad kõik UrbanStyle poed? |
| [`rollD_makseviisid.png`](images/rollD_makseviisid.png) | Milliseid makseviise kliendid kasutavad? |
| [`rollD_tehingud_online.png`](images/rollD_tehingud_online.png) | Leia tehingud, mis on tehtud veebipoe kaudu |
| [`rollD_tehingud_asukohata.png`](images/rollD_tehingud_asukohata.png) | Leia tehingud ilma asukoha infota. Mitu tehingut on, kus kaupluse asukoht on puudu (NULL)? |
| [`rollD_tehingudkokku_asukoht.png`](images/rollD_tehingudkokku_asukoht.png) | Loe tehingud kokku iga kaupluse asukoha kohta |
| [`rollD_onlinevspood_tehingud.png`](images/rollD_onlinevspood_tehingud.png) | Võrdle online vs pood tehingute arvu |
| [`rollD_sularahamaksed_Tartus.png`](images/rollD_sularahamaksed_Tartus.png) | Kombineeri tingimused: Leia sularahamaksed Tartus |

## Grupi Githubi ja esitluse lingid
- Meeskonna esitlus: [link](https://docs.google.com/presentation/d/1OSvAZDeuVsxKY09hgog5AWu8bpQH22dgcPJkZZhqlKk/edit?slide=id.p#slide=id.p)
- Meeskonna Github: [link](https://github.com/15sigrid/urbanstyle-sales-analytics/tree/main/week-1)