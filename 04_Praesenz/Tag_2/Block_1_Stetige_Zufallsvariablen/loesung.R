# Präsenztag 2, Block 1: Stetige Zufallsvariablen und Normalverteilung
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Dichte und Fläche, Gleich-, Normal- und Exponentialverteilung, Simulation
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
# a) Dichte und Flächen
f <- function(x) dunif(x, min = 0, max = 10)
f(3)                                       # 0.1: Höhe der Dichte, keine Wahrscheinlichkeit
punif(3, 0, 10)                            # 0.3 = P(X <= 3)
punif(7, 0, 10) - punif(2, 0, 10)          # 0.5 = P(2 < X <= 7)
integrate(f, lower = 2, upper = 7)$value   # 0.5: dieselbe Zahl als Fläche

curve(f, from = -2, to = 12, n = 1001, lwd = 2, col = navy, ylim = c(0, 0.15), xlab = "Wartezeit in Minuten",
      ylab = "Dichte", main = "P(2 < X <= 7) als Fläche")
rect(2, 0, 7, 0.1, col = adjustcolor(akzent, 0.4), border = NA)

# b) Genau 3 Minuten?
integrate(f, 3, 3)$value                   # 0: Eine Linie hat keine Fläche.
dunif(0.2, min = 0, max = 0.5)             # 2: Eine Dichte darf größer als 1 sein.

# c) Erwartungswert und Varianz als Integral
E <- integrate(function(x) x * f(x), 0, 10)$value
V <- integrate(function(x) (x - E)^2 * f(x), 0, 10)$value
c(E, V, sqrt(V))                           # 5  8.333  2.887
c((0 + 10) / 2, (10 - 0)^2 / 12)           # 5  8.333, mit den Formeln
# Deutung: Im Mittel wartet man 5 Minuten. Aus der Summe über x · P(X = x) bei diskreten
# Zufallsvariablen wird bei stetigen ein Integral über x · f(x).


# ============================================================
# Aufgabe 2: Normalverteilung
# ============================================================

# X: Füllmenge in Gramm, normalverteilt mit mu = 500 und sigma = 4
mu <- 500
sigma <- 4

# a) Weniger als 495 Gramm: standardisieren und kontrollieren
z <- (495 - mu) / sigma
z                                          # -1.25
pnorm(z)                                   # 0.1056, Standardnormalverteilung
pnorm(495, mean = mu, sd = sigma)          # 0.1056, ohne Umrechnung
# Vorsicht: R erwartet sigma = 4, nicht die Varianz 16.
pnorm(495, mean = mu, sd = 16)             # 0.3773: falsch

# b) Zwischen 495 und 505 Gramm
pnorm(505, mu, sigma) - pnorm(495, mu, sigma)     # 0.7887

# Fläche einfärben, als Funktion für beliebige Grenzen
flaeche <- function(von, bis, mu, sigma, titel = "") {
  curve(dnorm(x, mu, sigma), from = mu - 4 * sigma, to = mu + 4 * sigma, lwd = 2, col = navy,
        xlab = "x", ylab = "Dichte", main = titel)
  s <- seq(max(von, mu - 4 * sigma), min(bis, mu + 4 * sigma), length.out = 200)
  polygon(c(s[1], s, s[200]), c(0, dnorm(s, mu, sigma), 0), col = adjustcolor(akzent, 0.5), border = NA)
}
flaeche(495, 505, mu, sigma, "P(495 <= X <= 505) = 0,7887")
flaeche(-Inf, 495, mu, sigma, "P(X < 495) = 0,1056")

# c) Symmetrischer Bereich mit 95 % der Füllmengen
qnorm(c(0.025, 0.975), mu, sigma)          # 492.16  507.84

# d) Welcher Mittelwert, damit nur 1 % unter 495 Gramm liegt?
mu_neu <- 495 - qnorm(0.01) * sigma
mu_neu                                     # 504.31
pnorm(495, mu_neu, sigma)                  # 0.01, Probe
# Deutung: Gut 10 % der Packungen sind zu leicht. Stellt man die Anlage auf 504,31 Gramm ein, ist es
# noch 1 %; dafür enthält jede Packung im Mittel 4,31 Gramm mehr Kaffee.


# ============================================================
# Aufgabe 3: Ein, zwei und drei Standardabweichungen
# ============================================================

k <- 1:3
round(pnorm(k) - pnorm(-k), 4)                                          # 0.6827 0.9545 0.9973
round(pnorm(mu + k * sigma, mu, sigma) - pnorm(mu - k * sigma, mu, sigma), 4)   # dieselben Werte
# Deutung: Bei jeder Normalverteilung liegen rund 68 % der Werte höchstens eine Standardabweichung vom
# Erwartungswert entfernt, rund 95 % höchstens zwei und fast alle höchstens drei. mu und sigma sind egal.


# ============================================================
# Aufgabe 4: Exponentialverteilung
# ============================================================

# X: Lebensdauer einer Festplatte in Jahren, lambda = 0,2
lambda <- 0.2
1 - pexp(5, rate = lambda)                 # 0.3679 = P(X > 5)
pexp(2, rate = lambda)                     # 0.3297 = P(X <= 2)
qexp(0.5, rate = lambda)                   # 3.466, Median
log(2) / lambda                            # 3.466, von Hand
1 / lambda                                 # 5, Erwartungswert
curve(dexp(x, lambda), from = 0, to = 25, lwd = 2, col = navy, xlab = "Lebensdauer in Jahren", ylab = "Dichte",
      main = "Exponentialverteilung, lambda = 0,2")
abline(v = c(qexp(0.5, lambda), 1 / lambda), col = c(akzent, warn), lwd = 2, lty = 2)
legend("topright", col = c(akzent, warn), lwd = 2, lty = 2, legend = c("Median 3,47", "Erwartungswert 5"), bty = "n")
# Deutung: Die Verteilung ist rechtsschief. Wenige sehr lange Laufzeiten ziehen den Erwartungswert
# über den Median: Die Hälfte der Festplatten ist schon nach 3,47 Jahren ausgefallen.

# Schon 3 Jahre gelaufen, noch mindestens 5 weitere?
(1 - pexp(8, lambda)) / (1 - pexp(3, lambda))     # 0.3679, gleich P(X > 5)


# ============================================================
# Aufgabe 5: Simulation gegen Theorie
# ============================================================

# Füllmengen simulieren und mit Aufgabe 2 vergleichen
set.seed(686)
ergebnis <- t(sapply(c(10, 100, 1000, 10000), function(n) {
  probe <- rnorm(n, mu, sigma)
  c(n = n, mittel = mean(probe), varianz = mean((probe - mean(probe))^2), unter_495 = mean(probe < 495))
}))
round(ergebnis, 3)
#      n   Mittel Varianz unter 495
#     10  498.721  20.398     0.200
#    100  500.367  17.516     0.100
#   1000  499.971  15.903     0.109
#  10000  500.042  15.894     0.102   (Theorie: 500, 16, 0,1056)

probe <- rnorm(10000, mu, sigma)
hist(probe, freq = FALSE, breaks = 40, right = FALSE, col = akzent, border = "white", xlab = "Füllmenge in Gramm",
     ylab = "Dichte", main = "10.000 simulierte Packungen")
curve(dnorm(x, mu, sigma), add = TRUE, lwd = 2, col = warn)
# Deutung: Mit wachsendem n nähern sich Mittel, Varianz und Anteil den theoretischen Werten.
# Bei n = 10 kann eine Stichprobe deutlich danebenliegen.


# ============================================================
# Aufgabe 6 (freiwillig): Passt die Normalverteilung zu echten Daten?
# ============================================================

pruefe <- function(x, titel, einheit) {
  m <- mean(x)
  s <- sqrt(mean((x - m)^2))
  h <- hist(x, breaks = 25, right = FALSE, plot = FALSE)
  plot(h, freq = FALSE, col = akzent, border = "white", xlab = einheit, ylab = "Dichte", main = titel,
       ylim = c(0, 1.1 * max(h$density, dnorm(m, m, s))))
  curve(dnorm(x, m, s), add = TRUE, lwd = 2, col = warn)
  round(c(mittel = m, s = s, innerhalb_1s = mean(abs(x - m) <= s), innerhalb_2s = mean(abs(x - m) <= 2 * s)), 3)
}
# a) Breite des Kelchblatts von 150 Schwertlilien (Datensatz iris, in R enthalten)
pruefe(iris$Sepal.Width, "Schwertlilien (n = 150)", "Breite in cm")        # 3.057 0.434 0.673 0.967

# b) Dauer der Ausbrüche des Geysirs Old Faithful (Datensatz faithful, in R enthalten)
pruefe(faithful$eruptions, "Old Faithful (n = 272)", "Dauer in Minuten")   # 3.488 1.139 0.551 1.000
# Deutung: Bei der Normalverteilung wären es 0,683 und 0,954. Bei den Kelchblättern liegen
# die Anteile mit 0,673 und 0,967 nah daran, die Kurve passt gut, obwohl die Daten drei Arten mischen.
# Die Ausbrüche haben zwei Gipfel, kurze und lange. Mittelwert und Standardabweichung allein verraten das
# nicht, das Histogramm schon. Darum vor jeder Rechnung mit der Normalverteilung die Daten ansehen.
