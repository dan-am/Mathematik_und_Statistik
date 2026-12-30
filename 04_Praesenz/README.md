# Zwei Präsenztage

R-Skripte zu den Blöcken, in denen ihr mit R arbeitet. Jeder Ordner hat ein Gerüst mit Lücken (`# TODO`) und eine Musterlösung mit Deutungen. Setze vor dem Start das Arbeitsverzeichnis auf den Ordner des Skripts (Session > Set Working Directory > To Source File Location).

## Tag 1

| Block | Thema | Skripte | Daten |
|---|---|---|---|
| [1](Tag_1/Block_1_Zusammenhang_und_Regression/) | Zusammenhang und lineare Regression an einem Datensatz | `uebung.R`, `loesung.R` | `onlineshop.csv`, 120 Personen, fiktiv |
| 2 | Wahrscheinlichkeitsrechnung | ohne R | |
| [3](Tag_1/Block_3_Diskrete_Zufallsvariablen/) | Diskrete Zufallsvariablen: Binomial-, hypergeometrische und Poissonverteilung | `uebung.R`, `loesung.R` | im Skript |

## Tag 2

| Block | Thema | Skripte | Daten |
|---|---|---|---|
| [1](Tag_2/Block_1_Stetige_Zufallsvariablen/) | Stetige Zufallsvariablen, Normalverteilung, Erwartungswert und Varianz | `uebung.R`, `loesung.R` | `iris` und `faithful` (nur Aufgabe 6), in R enthalten |
| [2](Tag_2/Block_2_Gruppenarbeit/) | Gruppenarbeit: einen Datensatz beschreiben | `gruppenarbeit.R`, `daten.R`, `loesung.R` | vier Datensätze, in R enthalten |
| 3 | Präsentation der Gruppenergebnisse | Grafiken und Tabelle aus Block 2 | |

## Gruppenarbeit

Jede Gruppe trägt in `gruppenarbeit.R` ihren Buchstaben ein. Jeder Datensatz hat eine eigene Schwierigkeit.

| Gruppe | Datensatz | x und y | Worauf es ankommt |
|---|---|---|---|
| A | 32 Autos, Modelle 1973/74 (`mtcars`) | Gewicht und Verbrauch | ein drittes Merkmal, das Getriebe, hängt mit beiden zusammen |
| B | Luftqualität in New York 1973 (`airquality`) | Temperatur und Ozon | fehlende Werte, gekrümmter Zusammenhang |
| C | 150 Schwertlilien (`iris`) | Länge und Breite des Kelchblatts | der Zusammenhang dreht sich, wenn man die Arten trennt |
| D | 30 Abteilungen eines Finanzunternehmens (`attitude`) | Umgang mit Beschwerden und Gesamturteil | Merkmalsträger sind Abteilungen, nicht Personen |
