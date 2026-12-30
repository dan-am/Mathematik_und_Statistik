# Präsenztag 1, Block 3: Diskrete Zufallsvariablen
# Gerüst für die Arbeit in Gruppen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Erwartungswert und Varianz, Binomial-, hypergeometrische und Poissonverteilung
#
# So arbeitest du mit diesem Skript: erst von Hand rechnen, dann hier prüfen.
# An jeder Stelle mit „# TODO“ ergänzt du Code. Daten-Dateien und Zusatzpakete brauchst du nicht.
#
# Vier Buchstaben, ein Muster (Beispiel Binomialverteilung):
#   dbinom  P(X = x)        pbinom  P(X <= x)
#   qbinom  Quantil         rbinom  Zufallszahlen
# Genauso: dhyper/phyper und dpois/ppois

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"


# ============================================================
# Aufgabe 1: Erwartungswert und Varianz
# ============================================================

# X: Reklamationen an einem Tag
x <- 0:3
p <- c(0.50, 0.30, 0.15, 0.05)
plot(x, p, type = "h", lwd = 6, col = navy, ylim = c(0, 0.6), xlab = "Reklamationen", ylab = "P(X = x)", xaxt = "n")
axis(1, at = x)

# a) Erwartungswert, Varianz, Standardabweichung
# TODO: E <- sum(x * p) ; V <- ...

# b) Tageskosten Y = 20X + 50: einmal über die Werte von Y, einmal mit den Rechenregeln
# TODO:

# c) Simulation: 10.000 Tage
set.seed(686)
tage <- sample(x, size = 10000, replace = TRUE, prob = p)
# TODO: relative Häufigkeiten, Mittel und Varianz (1/n) mit p, E und V vergleichen


# ============================================================
# Aufgabe 2: Binomialverteilung
# ============================================================

# X: Abschlüsse bei 20 Gesprächen, je mit Wahrscheinlichkeit 0,15

# a) Genau 3, höchstens 2, mindestens 5 Abschlüsse
# TODO: dbinom(...), pbinom(...), 1 - pbinom(...)
# Vorsicht bei „mindestens 5“: Was ziehst du von 1 ab?

# b) Grafik für k = 0 bis 12, „mindestens 5“ in einer anderen Farbe
k <- 0:12
# TODO: barplot(dbinom(k, 20, 0.15), names.arg = k, col = ifelse(k >= 5, warn, akzent))

# c) Erwartungswert und Varianz
# TODO:

# d) Simulation: 10.000-mal 20 Gespräche mit rbinom(10000, size = 20, prob = 0.15)
# TODO: Wie oft gibt es mindestens 5 Abschlüsse?


# ============================================================
# Aufgabe 3: Hypergeometrische Verteilung
# ============================================================

# X: defekte Bauteile unter 5 gezogenen; Lieferung mit 50 Teilen, davon 6 defekt
N <- 50
K <- 6
n <- 5

# a) P(X = 0), P(X >= 1), P(X = 1): mit choose() und mit dhyper(x, K, N - K, n)
# TODO:

# b) Vergleich mit dem Ziehen mit Zurücklegen: dbinom(0:5, n, K / N)
# TODO: Was ändert sich bei einer Lieferung mit 5.000 Teilen, davon 600 defekt?


# ============================================================
# Aufgabe 4: Poissonverteilung
# ============================================================

# a) Dringende Tickets pro Stunde, lambda = 4: P(X = 2), P(X <= 2), P(X > 6)
# TODO:

# b) 500 Überweisungen, Fehlerwahrscheinlichkeit 0,004: exakt (Binomial) und genähert (Poisson)
# TODO: Welches lambda wählst du?


# ============================================================
# Aufgabe 5: Welche Verteilung passt?
# ============================================================

# Erst die Verteilung begründen, dann rechnen.
# a) 30 Pakete, jedes kommt unabhängig mit Wahrscheinlichkeit 0,1 beschädigt an. Genau 2 beschädigt?
# TODO:
# b) Von 25 Personen studieren 10 DSM. Vier werden ausgelost. Genau 2 aus DSM?
# TODO:
# c) Im Mittel gehen 6 Bestellungen pro Stunde ein. Mehr als 10 in einer Stunde?
# TODO:
# d) Zehn Fragen mit je vier Antworten, alles geraten. Mindestens 5 richtig?
# TODO:


# ============================================================
# Aufgabe 6 (freiwillig): Quantile helfen beim Planen
# ============================================================

# Im Mittel 6 Bestellungen pro Stunde (Poisson). Wie viele muss das Team schaffen,
# damit es in mindestens 95 % der Stunden reicht?
# TODO: qpois(0.95, 6) und die Probe mit ppois()
