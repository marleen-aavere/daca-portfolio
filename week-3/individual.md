# Week 3 – SQL JOIN-id

## Nädala 3 eesmärgid
- Ühendada kaks tabelit INNER JOIN-iga, kasutades `ON` klauslit ja tabeli aliaseid.
- Leida "kadunud" andmeid mustriga `LEFT JOIN` + `WHERE ... IS NULL`.

## Mida ma tegin?

### Individuaalne
- Originaaltabeli puhastus: kustuta sales duplikaadid, paranda tuleviku kuupäevad ja ühtlusta linnanimed customers tabelis.
- Inventory CSV fail lisatud Supabase'i.
- Failid: [`W3_JOINs.sql`](W3_JOINs.sql) , [`W3_Kliendiraport`](W3_Kliendiraport.sql)
- NotebookLM-i lisasin 2 uut RAG faili
- INNER JOIN näitab ainult ridu, kus mõlemas tabelis on sobivus. Süntaks: FROM a INNER JOIN b ON a.key = b.key.
- LEFT JOIN säilitab kõik read vasakust tabelist. Kui paremal sobivust pole, on veerud NULL.
- LEFT JOIN + WHERE ... IS NULL leiab read, mis on ainult vasakus tabelis. Selle abil leiad kliente, kes pole ostnud, ja tooteid, mida pole müüdud. IS NULL tingimus käib parema tabeli veeru kohta.
- Mitme tabeli JOIN: alustada põhitabelist (tavaliselt sales) ja lisada iga JOIN-iga uus "kiht". JOIN-id lahendatakse kirjutatud järjekorras.
- RIGHT JOIN on LEFT JOIN-i peegelpilt. A LEFT JOIN B annab sama tulemuse kui B RIGHT JOIN A, seepärast kasutatakse praktikas peamiselt LEFT JOIN-i.

### Grupitöö (Sales Analytics team)
Minu roll: **Roll B – kadunud kliendid**. Tuvastasin `customers LEFT JOIN sales` ja `WHERE sale_id IS NULL` abil kliendid, kes on registreerunud, kuid pole kunagi ostnud.

- 599 klienti 3150-st (19%) pole kunagi ostnud, ehk iga viies.
- 72% kadunutest elab Tallinnas (231), Tartus (133) ja Pärnus (70).
- Ostudeta registreerujate arv kasvas 2024. aasta lõpus järsult: haripunkt 53 kuus (2023. aastal keskmiselt 7).
- 44 gold-taseme klienti pole midagi ostnud.
- Andmekvaliteet: tõenäoliselt umbes 22 duplikaati ja 79 kadunud kliendil puudub e-post.

Päringud: [`W3_Grupitöö`](W3_Grupitöö) 

## Mida ma õppisin?
- INNER JOIN jätab välja read, millel pole vastet (külalisostud kadusid).
- LEFT JOIN säilitab kõik vasaku tabeli read ja `WHERE ... IS NULL` leiab neist need, millel pole vastet (nt kliendid, kes pole kunagi ostnud).
- GROUP BY teeb grupid ainult nendest väärtustest, mis andmetes on olemas (3 poodi + NULL).
- FILTER (WHERE …) teeb pikast tabelist laia, loetavama tabeli.
- ORDER BY sorteerib ainult nimetatud veeru järgi.
-  JOIN annab alati rohkem või sama palju ridu kui INNER JOIN, mitte kunagi vähem.
- Otsustuspuu: ainult ostnud kliendid → INNER JOIN. Kõik kliendid → LEFT JOIN. Mitteostnud kliendid → LEFT JOIN + IS NULL.
