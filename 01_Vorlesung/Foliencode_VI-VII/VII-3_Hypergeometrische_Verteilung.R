# Kurzbeispiel: Hypergeometrische Verteilung

# Beispiel: 40 Bauteile mit Ausschussquote 12,5 %,
# also 5 defekte; 4 Bauteile werden ausgewählt.
N <- 40    # Tagesproduktion
K <- 5     # defekte Bauteile
n <- 4     # ausgewählte Bauteile
x <- 0:n   # mögliche Werte von X

# Wahrscheinlichkeitsfunktion P(X = x)
pmf <- dhyper(x, K, N - K, n)

plot(x, pmf, type = "h", lwd = 3,
     xlab = "Anzahl der defekten Bauteile",
     ylab = "P(X = x)",
     main = "Hypergeometrische Verteilung")

# Wahrscheinlichkeit für genau 2 defekte Bauteile
dhyper(2, K, N - K, n)
## [1] 0.06510559
