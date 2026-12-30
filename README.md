# Mathematik und Statistik mit R und Excel

R-Skripte, Übungen und eine Excel-Mappe zum Bachelormodul AMS02 „Angewandte Mathematik und Statistik“ an der Digital Business University (DBU), Prof. Dr. Daniel Ambach. Das Material reicht von Mengen und Summenzeichen über die deskriptive Statistik und die lineare Regression bis zu diskreten und stetigen Verteilungen.

Das Material lehnt sich an den Kurs an. Alle Beispieldaten sind fiktiv oder in R enthalten, viele Aufgaben und Ergebnisse weichen deshalb vom Kursmaterial ab. Es steht unter der Lizenz [CC BY 4.0](#lizenz).

## Loslegen

1. R und RStudio installieren, erst R, dann RStudio. Ohne Installation geht es mit [Posit Cloud](https://posit.cloud) im Browser.
2. Das Repository klonen oder als ZIP herunterladen und `AMS02_R_Excel.Rproj` öffnen.
3. Ein Skript öffnen und Zeile für Zeile ausführen: Strg+Enter, auf dem Mac Cmd+Enter.

Die Skripte lesen ihre Daten aus dem eigenen Ordner. Setze deshalb vor dem Einlesen das Arbeitsverzeichnis: in RStudio über Session > Set Working Directory > To Source File Location. Zusatzpakete brauchst du nicht, alles läuft mit Base R. Geprüft mit R 4.6.1.

## Aufbau

| Ordner | Inhalt |
|---|---|
| [`01_Vorlesung/`](01_Vorlesung/) | sieben R-Beispiele zu Verteilungen und vier Kurzbeispiele |
| [`02_Uebung/`](02_Uebung/) | R-Übungen I bis V, Simulationsaufgabe, Excel-Übung zur Regression |
| [`03_Virtuelle_Klassenzimmer/`](03_Virtuelle_Klassenzimmer/) | Live-Coding aus den Online-Terminen |
| [`04_Praesenz/`](04_Praesenz/) | Skripte für zwei Präsenztage: Online-Shop, Zufallsvariablen, Gruppenarbeit |

## R-Übungen I bis V

Jede Übung besteht aus dem Aufgabenblatt `uebung.pdf`, dem Gerüst `uebung.R` (Lücken mit `# TODO`), der Musterlösung `loesung.R` und den Daten. Am Ende steht je eine freiwillige Zusatzaufgabe.

| Übung | Themen | Daten |
|---|---|---|
| [I Mathematische Grundlagen](02_Uebung/R-Uebung_I_Mathematische_Grundlagen/) | Vektoren und Mengen, Mengenoperationen, Intervalle, Runden, Summenzeichen | im Skript |
| [II Häufigkeitsverteilungen](02_Uebung/R-Uebung_II_Haeufigkeitsverteilungen/) | Häufigkeitstabelle, Säulen- und Kreisdiagramm, Klassen und Histogramm, empirische Verteilungsfunktion | `zahlungsart.csv`, `bestellwerte.csv`, `bewerbungen.csv` |
| [III Lage, Streuung, Konzentration](02_Uebung/R-Uebung_III_Lage_Streuung_Konzentration/) | Lagemaße, geometrisches Mittel, Varianz mit 1/n, Boxplot, Lorenzkurve und Gini-Koeffizient | im Skript |
| [IV Zusammenhang zweier Merkmale](02_Uebung/R-Uebung_IV_Zusammenhang_zweier_Merkmale/) | Kontingenztafel, χ² und C*, Kovarianz und Korrelation, Rangkorrelation | `newsletter.csv`, sonst im Skript |
| [V Lineare Regression](02_Uebung/R-Uebung_V_Lineare_Regression/) | Regressionsgerade mit `lm()`, Prognose, Residuen, R² | `wohnungen.csv`, `gasverbrauch.csv`, `laeufe.csv` |

## Verteilungen in R

| Datei | Thema |
|---|---|
| [`R-Beispiel_01_Dichte_und_Verteilungsfunktion.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_01_Dichte_und_Verteilungsfunktion.R) | Dichte, Verteilungsfunktion und Wahrscheinlichkeiten |
| [`R-Beispiel_02_Binomialverteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_02_Binomialverteilung.R) | Binomialverteilung |
| [`R-Beispiel_03_Hypergeometrische_Verteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_03_Hypergeometrische_Verteilung.R) | Hypergeometrische Verteilung |
| [`R-Beispiel_04_Poissonverteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_04_Poissonverteilung.R) | Poissonverteilung |
| [`R-Beispiel_05_Stetige_Gleichverteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_05_Stetige_Gleichverteilung.R) | Stetige Gleichverteilung |
| [`R-Beispiel_06_Normalverteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_06_Normalverteilung.R) | Normalverteilung |
| [`R-Beispiel_07_Exponentialverteilung.R`](01_Vorlesung/R-Beispiele_VI-VII/R-Beispiel_07_Exponentialverteilung.R) | Exponentialverteilung |

Dazu kommen vier Kurzbeispiele in [`Foliencode_VI-VII/`](01_Vorlesung/Foliencode_VI-VII/) und eine Aufgabe zur Simulation von Verteilungen: [Aufgabe](02_Uebung/R-Aufgabe_Simulation/Aufgabe.md), [Lösung](02_Uebung/R-Aufgabe_Simulation/Loesung_Uebungsaufgaben_in_R.R).

## Lineare Regression in Excel

[`Lineare_Regression.xlsx`](02_Uebung/Excel_Regression/Lineare_Regression.xlsx) enthält die Aufgaben, zwei Datensätze mit Eingabefeldern und zwei Lösungsblätter mit Formeln und Diagrammen. Die Daten sind dieselben wie in R-Übung V (Lieferwagen und Wohnungen), du kannst also beide Wege vergleichen.

## Definitionen und Voreinstellungen von R

Einige Voreinstellungen von R weichen von den Definitionen in diesem Material ab. Die Skripte rechnen so:

| Größe | Definition | in R |
|---|---|---|
| Klassen | [b<sub>j−1</sub>, b<sub>j</sub>), untere Grenze gehört dazu | `cut(x, breaks, right = FALSE)`, `hist(..., right = FALSE)` |
| Runden | kaufmännisch | `round()` rundet eine exakte 5 zur geraden Ziffer |
| Quantile | Mittel der beiden Nachbarn, wenn n · p ganzzahlig ist | `quantile(x, p, type = 2)`, `IQR(x, type = 2)` |
| Varianz, Kovarianz | Teiler n | `mean((x - mean(x))^2)`; `var()`, `sd()` und `cov()` teilen durch n − 1 |
| Chi-Quadrat | ohne Yates-Korrektur | `chisq.test(tafel, correct = FALSE)` |
| Gini-Koeffizient | normiert mit n / (n − 1) | als eigene Funktion in R-Übung III |

## Daten

Alle CSV-Dateien und die Zahlen in den Skripten sind fiktiv, Ähnlichkeiten mit echten Unternehmen oder Personen sind Zufall. Die Gruppenarbeit und eine Zusatzaufgabe nutzen Datensätze, die R mitliefert (`mtcars`, `airquality`, `iris`, `attitude`, `faithful`, `anscombe`); ihre Quellen nennt die Hilfe, etwa `?mtcars`. CSV-Format: Komma als Trennzeichen, Punkt als Dezimalzeichen, UTF-8.

## Lizenz

Texte, Aufgaben, Skripte, CSV-Dateien und die Excel-Mappe stehen unter [Creative Commons Namensnennung 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/deed.de), den vollständigen Text enthält [`LICENSE`](LICENSE). Du darfst das Material teilen und verändern, auch kommerziell. Nenne dabei den Urheber, verlinke die Lizenz und mach Änderungen kenntlich, zum Beispiel so:

> „Mathematik und Statistik mit R und Excel“, Daniel Ambach, https://github.com/dan-am/Mathematik_und_Statistik, CC BY 4.0

Die Datensätze, die R mitliefert, gehören nicht dazu. Die Skripte rufen sie nur auf, für sie gelten die Lizenz von R und die Quellen in der Hilfe.
