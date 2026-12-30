# Präsenztag 2, Block 1: Stetige Zufallsvariablen und Normalverteilung
# Gerüst für die Arbeit in Gruppen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Dichte und Fläche, Gleich-, Normal- und Exponentialverteilung, Simulation
#
# So arbeitest du mit diesem Skript: erst von Hand rechnen, dann hier prüfen.
# An jeder Stelle mit „# TODO“ ergänzt du Code. Zusatzpakete brauchst du nicht.
#
# Bei stetigen Zufallsvariablen ist die Wahrscheinlichkeit eine Fläche unter der Dichte.
#   dnorm  Dichte f(x)      pnorm  Verteilungsfunktion F(x) = P(X <= x)
#   qnorm  Quantil          rnorm  Zufallszahlen
# Genauso: dunif/punif und dexp/pexp
#
# Daten: iris und faithful, beide in R enthalten.

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"


# ============================================================
# Aufgabe 1: Dichte und Fläche, Gleichverteilung
# ============================================================

# X: Wartezeit auf die S-Bahn in Minuten, gleichverteilt auf [0, 10)
f <- function(x) dunif(x, min = 0, max = 10)
curve(f, from = -2, to = 12, n = 1001, lwd = 2, col = navy, ylim = c(0, 0.15), xlab = "Wartezeit in Minuten", ylab = "Dichte")

# a) P(X <= 3) und P(2 < X <= 7): mit punif() und als Fläche mit integrate(f, 2, 7)
# TODO: Was bedeutet f(3) = 0,1?

# b) Wie groß ist P(X = 3)? Kann eine Dichte größer als 1 sein? Probiere dunif(0.2, min = 0, max = 0.5).
# TODO:

# c) Erwartungswert und Varianz als Integral, zum Vergleich mit den Formeln
# TODO: E <- integrate(function(x) x * f(x), 0, 10)$value ; V <- ...


# ============================================================
# Aufgabe 2: Normalverteilung
# ============================================================

# X: Füllmenge in Gramm, normalverteilt mit mu = 500 und sigma = 4
mu <- 500
sigma <- 4

# a) Weniger als 495 Gramm: erst standardisieren, dann direkt mit pnorm(495, mean = mu, sd = sigma)
# TODO: Was passiert, wenn du statt sigma die Varianz einsetzt?

# b) Zwischen 495 und 505 Gramm
# TODO:

# Hilfsfunktion: färbt die Fläche zwischen zwei Grenzen ein
flaeche <- function(von, bis, mu, sigma, titel = "") {
  curve(dnorm(x, mu, sigma), from = mu - 4 * sigma, to = mu + 4 * sigma, lwd = 2, col = navy,
        xlab = "x", ylab = "Dichte", main = titel)
  s <- seq(max(von, mu - 4 * sigma), min(bis, mu + 4 * sigma), length.out = 200)
  polygon(c(s[1], s, s[200]), c(0, dnorm(s, mu, sigma), 0), col = adjustcolor(akzent, 0.5), border = NA)
}
flaeche(495, 505, mu, sigma)

# c) Symmetrischer Bereich mit 95 % der Füllmengen
# TODO: qnorm(c(..., ...), mu, sigma)

# d) Welcher Mittelwert, damit nur 1 % der Packungen unter 495 Gramm liegt?
# TODO: Probe mit pnorm()


# ============================================================
# Aufgabe 3: Ein, zwei und drei Standardabweichungen
# ============================================================

# TODO: P(mu − k · sigma <= X <= mu + k · sigma) für k = 1, 2, 3.
# Rechne es für N(0, 1) und für die Füllmengen. Was fällt auf?


# ============================================================
# Aufgabe 4: Exponentialverteilung
# ============================================================

# X: Lebensdauer einer Festplatte in Jahren, lambda = 0,2
lambda <- 0.2
# TODO: P(X > 5), P(X <= 2), Median mit qexp(0.5, rate = lambda), Erwartungswert 1 / lambda
# Warum liegt der Erwartungswert über dem Median?
# TODO: P(X > 8 | X > 3) und Vergleich mit P(X > 5)


# ============================================================
# Aufgabe 5: Simulation gegen Theorie
# ============================================================

set.seed(686)
probe <- rnorm(10, mu, sigma)
# TODO: Mittel, Varianz (1/n) und Anteil unter 495 Gramm für n = 10, 100, 1000, 10000. Was ändert sich?
# TODO: Histogramm mit freq = FALSE und die Dichte dazu: curve(dnorm(x, mu, sigma), add = TRUE)


# ============================================================
# Aufgabe 6 (freiwillig): Passt die Normalverteilung zu echten Daten?
# ============================================================

breite <- iris$Sepal.Width     # Breite des Kelchblatts von 150 Schwertlilien in cm, in R enthalten
# TODO: Histogramm von breite mit passender Normalverteilung; Anteil innerhalb von 1 und 2 Standardabweichungen
# TODO: dasselbe mit faithful$eruptions (Ausbrüche des Geysirs Old Faithful, in R enthalten)
