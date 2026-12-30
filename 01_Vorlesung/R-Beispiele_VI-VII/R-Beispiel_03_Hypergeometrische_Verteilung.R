# R-Beispiel 3: Hypergeometrische Verteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.3 Hypergeometrische Verteilung

# Beispiel: Eine Urne enthält 40 Kugeln, davon 5 rote und 35 blaue.
# Wir ziehen 4 Kugeln ohne Zurücklegen; X ist die Zahl der roten Kugeln.

N <- 40   # Anzahl der Kugeln in der Urne
K <- 5    # Anzahl der roten Kugeln
n <- 4    # Anzahl der gezogenen Kugeln
x <- 0:n  # mögliche Werte von X

# Verteilungsfunktion F(x) = P(X <= x), eine Treppenfunktion
plot(x, phyper(x, K, N - K, n), type = "s", lwd = 2, ylim = c(0, 1),
     xlab = "Anzahl der roten Kugeln", ylab = "F(x)",
     main = "Verteilungsfunktion der hypergeometrischen Verteilung")

# Wahrscheinlichkeitsfunktion P(X = x)
plot(x, dhyper(x, K, N - K, n), type = "h", lwd = 2,
     xlab = "Anzahl der roten Kugeln", ylab = "Wahrscheinlichkeit",
     main = "Hypergeometrische Verteilung")

# Wahrscheinlichkeit für genau 2 rote Kugeln
dhyper(2, K, N - K, n)
