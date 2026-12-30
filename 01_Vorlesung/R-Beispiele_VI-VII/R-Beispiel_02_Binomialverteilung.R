# R-Beispiel 2: Binomialverteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.2 Binomialverteilung

# Beispiel: Ein Medikament wirkt mit Wahrscheinlichkeit 0,9.
# X ist die Zahl der Personen unter 50 Behandelten, bei denen es wirkt.

n <- 50    # Anzahl der Versuche
p <- 0.9   # Erfolgswahrscheinlichkeit
x <- 0:n   # mögliche Anzahl von Erfolgen

# Wahrscheinlichkeitsfunktion der Binomialverteilung
wahrscheinlichkeiten <- dbinom(x, n, p)

# Balkendiagramm der Wahrscheinlichkeitsfunktion
barplot(wahrscheinlichkeiten, names.arg = x,
        xlab = "Anzahl der Erfolge", ylab = "Wahrscheinlichkeit",
        main = "Binomialverteilung mit n = 50 und p = 0,9")

# Wahrscheinlichkeit, dass das Medikament bei genau 48 von 50 Personen wirkt
dbinom(48, n, p)
