# R-Beispiel 1: Histogramm, Dichte und Verteilungsfunktion
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VI.9 Berechnungen von Wahrscheinlichkeiten

# Zufallsstichprobe mit 50 Beobachtungen aus einer Normalverteilung
# mit Erwartungswert 50 und Standardabweichung 10
set.seed(123)  # macht das Ergebnis reproduzierbar
daten <- rnorm(50, mean = 50, sd = 10)

# Geschätzte Dichte und empirische Verteilungsfunktion
dichte <- density(daten)
vf <- ecdf(daten)

# Histogramm mit geschätzter Dichte
hist(daten, freq = FALSE, main = "Histogramm mit geschätzter Dichte",
     xlab = "x", ylab = "Dichte")
lines(dichte, col = "red")

# Grafik der empirischen Verteilungsfunktion
plot(vf, main = "Empirische Verteilungsfunktion", xlab = "x", ylab = "F(x)")
