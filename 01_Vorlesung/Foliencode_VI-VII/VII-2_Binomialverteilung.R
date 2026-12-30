# Kurzbeispiel: Binomialverteilung

# Beispiel: Ein Heilmittel wirkt mit Wahrscheinlichkeit 0,9.
# X ist die Zahl der Patienten unter 50, bei denen es wirkt.
n <- 50     # Anzahl der Versuche
p <- 0.9    # Erfolgswahrscheinlichkeit
x <- 0:n    # mögliche Anzahl von Erfolgen

# Wahrscheinlichkeitsfunktion P(X = x) der Binomialverteilung
wahrscheinlichkeiten <- dbinom(x, n, p)

# Balkendiagramm der Wahrscheinlichkeitsfunktion
barplot(wahrscheinlichkeiten, names.arg = x,
        xlab = "Anzahl der Erfolge", ylab = "Wahrscheinlichkeit",
        main = "Binomialverteilung mit n = 50 und p = 0,9")

# Wahrscheinlichkeit, dass es bei genau 48 von 50 Patienten wirkt
dbinom(48, n, p)
## [1] 0.0779429
