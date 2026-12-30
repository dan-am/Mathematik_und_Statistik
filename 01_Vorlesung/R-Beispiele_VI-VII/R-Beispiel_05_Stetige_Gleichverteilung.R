# R-Beispiel 5: Stetige Gleichverteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.6 Gleichverteilung

# 1.000 gleichverteilte Zufallszahlen zwischen 0 und 30
set.seed(123)
x <- runif(1000, min = 0, max = 30)

par(mfrow = c(1, 2))  # zwei Grafiken nebeneinander

# Histogramm mit der Dichte der Gleichverteilung (blau)
hist(x, freq = FALSE, ylab = "Dichte", main = "Dichte der Gleichverteilung")
curve(dunif(x, min = 0, max = 30), add = TRUE, col = "blue")

# Empirische Verteilungsfunktion mit der Verteilungsfunktion (blau)
plot(ecdf(x), main = "Verteilungsfunktion der Gleichverteilung")
curve(punif(x, min = 0, max = 30), add = TRUE, col = "blue")

par(mfrow = c(1, 1))
