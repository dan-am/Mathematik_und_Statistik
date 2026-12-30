# Kurzbeispiel: Berechnungen von Wahrscheinlichkeiten

# Zufallsstichprobe: 50 Werte aus einer
# Normalverteilung mit mu = 50 und sigma = 10
set.seed(123)
daten <- rnorm(50, mean = 50, sd = 10)

# Geschätzte Dichte und empirische Verteilungsfunktion
dichte <- density(daten)
vf <- ecdf(daten)

# Histogramm mit geschätzter Dichte
hist(daten, freq = FALSE, xlab = "x", ylab = "Dichte",
     main = "Histogramm mit geschätzter Dichte")
lines(dichte, col = "red")

# Grafik der empirischen Verteilungsfunktion
plot(vf, main = "Empirische Verteilungsfunktion")
