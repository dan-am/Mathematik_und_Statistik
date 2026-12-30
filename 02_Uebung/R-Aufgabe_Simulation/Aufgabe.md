# Übungsaufgaben in R: Simulation von Verteilungen

Zu den Abschnitten VI und VII. Lege für deine Lösung eine eigene Skriptdatei an.

Simuliere einhundert Zufallsvariablen, die

- a) gleichverteilt auf [0; 1] (`runif`),
- b) standardnormalverteilt (`rnorm`),
- c) t-verteilt mit 10 Freiheitsgraden (`rt`) und
- d) χ²-verteilt mit 10 Freiheitsgraden (`rchisq`) sind.

Zeichne für jeden Unterpunkt ein Histogramm und füge die Dichtefunktion der jeweiligen Verteilung als farbige Kurve hinzu. Setze für die Simulation mit `set.seed()` den Startwert 123. Wiederhole die Simulation für 10.000 Zufallsvariablen.

e) Simuliere je 10.000 Werte aus den Verteilungen dieses Abschnitts mit den Parametern der R-Beispiele 2 bis 7: Binomialverteilung (n = 50, p = 0,9), hypergeometrische Verteilung (N = 40, K = 5, n = 4), Poissonverteilung (λ = 3), stetige Gleichverteilung auf [0; 30], Standardnormalverteilung und Exponentialverteilung (λ = 0,5). Berechne jeweils Mittelwert, Median, Varianz und das 0,9-Quantil und vergleiche Mittelwert und Varianz mit den theoretischen Werten.

Lösung: [`Loesung_Uebungsaufgaben_in_R.R`](Loesung_Uebungsaufgaben_in_R.R)
