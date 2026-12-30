# R-Beispiel 4: Poissonverteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.4 Poissonverteilung

# Beispiel: Im betrachteten Zeitraum ereignen sich im Mittel 3 Unfälle (lambda = 3).

lambda <- 3
x <- 0:12

plot(x, dpois(x, lambda), type = "h", lwd = 2,
     xlab = "Anzahl der Unfälle", ylab = "Wahrscheinlichkeit",
     main = "Poissonverteilung mit lambda = 3")

# Wahrscheinlichkeit für genau 2 Unfälle
dpois(2, lambda)
