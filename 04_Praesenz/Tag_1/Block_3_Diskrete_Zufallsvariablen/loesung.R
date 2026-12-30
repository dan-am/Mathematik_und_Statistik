# Präsenztag 1, Block 3: Diskrete Zufallsvariablen
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Erwartungswert und Varianz, Binomial-, hypergeometrische und Poissonverteilung
#
# Vier Buchstaben, ein Muster (Beispiel Binomialverteilung):
#   dbinom  P(X = x)        pbinom  P(X <= x)
#   qbinom  Quantil         rbinom  Zufallszahlen
# Var(X) einer Zufallsvariablen ist ein Erwartungswert; hier gibt es keinen Teiler n oder n − 1.

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"


# ============================================================
# Aufgabe 1: Erwartungswert und Varianz
# ============================================================

# X: Reklamationen an einem Tag
x <- 0:3
p <- c(0.50, 0.30, 0.15, 0.05)
sum(p)                                     # 1, sonst ist es keine Verteilung
plot(x, p, type = "h", lwd = 6, col = navy, ylim = c(0, 0.6), xlab = "Reklamationen", ylab = "P(X = x)", xaxt = "n",
     main = "Wahrscheinlichkeitsfunktion")
axis(1, at = x)

# a) Erwartungswert, Varianz, Standardabweichung
E <- sum(x * p)
V <- sum((x - E)^2 * p)
c(E = E, Var = V, sigma = sqrt(V))         # 0.75  0.7875  0.8874

# b) Tageskosten Y = 20X + 50
y <- 20 * x + 50
E_y <- sum(y * p)
V_y <- sum((y - E_y)^2 * p)
c(E_y, V_y, sqrt(V_y))                     # 65  315  17.75
c(20 * E + 50, 20^2 * V)                   # 65  315: dieselben Werte aus den Rechenregeln

# c) Simulation: 10.000 Tage
set.seed(686)
tage <- sample(x, size = 10000, replace = TRUE, prob = p)
prop.table(table(tage))                    # 0.4981 0.3002 0.1527 0.0490
mean(tage)                                 # 0.7526
mean((tage - mean(tage))^2)                # 0.7856
# Deutung: Die relativen Häufigkeiten liegen nahe an den Wahrscheinlichkeiten, das Mittel nahe am
# Erwartungswert. 0,75 Reklamationen gibt es an keinem Tag; es ist der Durchschnitt auf lange Sicht.


# ============================================================
# Aufgabe 2: Binomialverteilung
# ============================================================

# X: Abschlüsse bei 20 Gesprächen, je mit Wahrscheinlichkeit 0,15; X ~ B(20; 0,15)
n <- 20
p <- 0.15

# a) Genau 3, höchstens 2, mindestens 5
dbinom(3, n, p)                           # 0.2428
choose(20, 3) * 0.15^3 * 0.85^17           # 0.2428, von Hand
pbinom(2, n, p)                           # 0.4049
1 - pbinom(4, n, p)                       # 0.1702
1 - pbinom(5, n, p)                       # 0.0673: falsch, das ist P(X > 5) = P(X >= 6)
# Merke: Bei „mindestens k“ zieht man P(X <= k − 1) ab.

# b) Grafik, mindestens 5 hervorgehoben
k <- 0:12
barplot(dbinom(k, n, p), names.arg = k, col = ifelse(k >= 5, warn, akzent), xlab = "Anzahl Abschlüsse",
        ylab = "P(X = k)", main = "B(20; 0,15), rot: mindestens 5")

# c) Erwartungswert und Varianz
c(n * p, n * p * (1 - p))                  # 3  2.55
sum(0:n * dbinom(0:n, n, p))              # 3, aus der Definition

# d) Simulation: 10.000-mal 20 Gespräche
set.seed(686)
abschluesse <- rbinom(10000, size = n, prob = p)
mean(abschluesse >= 5)                     # 0.1719, nahe an 0.1702
mean(abschluesse)                          # 3.0061
# Deutung: An rund 17 von 100 Tagen mit 20 Gesprächen gibt es fünf oder mehr Abschlüsse.


# ============================================================
# Aufgabe 3: Hypergeometrische Verteilung
# ============================================================

# X: defekte Bauteile unter 5 gezogenen; Lieferung mit 50 Teilen, davon 6 defekt
N <- 50
K <- 6
n <- 5

# a) Von Hand und mit dhyper(x, defekte, einwandfreie, Stichprobe)
choose(K, 0) * choose(N - K, n) / choose(N, n)   # 0.5126
dhyper(0, K, N - K, n)                     # 0.5126
1 - dhyper(0, K, N - K, n)                 # 0.4874, mindestens ein defektes Teil
dhyper(1, K, N - K, n)                     # 0.3844

# b) Vergleich mit dem Ziehen mit Zurücklegen, B(5; 0,12)
vergleich <- rbind(ohne_50   = dhyper(0:5, K, N - K, n),
                   ohne_5000 = dhyper(0:5, 600, 4400, n),
                   mit       = dbinom(0:5, n, K / N))
colnames(vergleich) <- 0:5
round(vergleich, 4)                        # x = 0: 0.5126  0.5276  0.5277
barplot(vergleich, beside = TRUE, col = c(navy, akzent, "grey70"), xlab = "defekte Bauteile", ylab = "P(X = x)",
        legend.text = c("ohne Zurücklegen, N = 50", "ohne Zurücklegen, N = 5.000", "mit Zurücklegen"),
        args.legend = list(bty = "n"), main = "Mit und ohne Zurücklegen")
# Deutung: Schon bei 50 Teilen liegen die Werte nahe beieinander. Bei 5.000 Teilen und gleichem Anteil
# defekter Teile ist kaum noch ein Unterschied zu sehen: Fünf Teile weniger ändern die Zusammensetzung fast nicht.


# ============================================================
# Aufgabe 4: Poissonverteilung
# ============================================================

# a) Dringende Tickets pro Stunde, lambda = 4
dpois(2, 4)                                # 0.1465
4^2 / factorial(2) * exp(-4)               # 0.1465, von Hand
ppois(2, 4)                                # 0.2381
1 - ppois(6, 4)                            # 0.1107, mehr als 6

# b) Fehlerhafte Überweisungen: B(500; 0,004) und die Näherung mit lambda = n · p = 2
c(exakt = dbinom(0, 500, 0.004), genaehert = dpois(0, 2))   # 0.1348  0.1353
c(exakt = pbinom(3, 500, 0.004), genaehert = ppois(3, 2))   # 0.8575  0.8571
k <- 0:8
barplot(rbind(dbinom(k, 500, 0.004), dpois(k, 2)), beside = TRUE, names.arg = k, col = c(navy, akzent),
        legend.text = c("Binomial", "Poisson"), args.legend = list(bty = "n"), xlab = "fehlerhafte Überweisungen",
        ylab = "Wahrscheinlichkeit", main = "Großes n, kleines p")
max(abs(dbinom(0:12, 500, 0.004) - dpois(0:12, 2)))         # 0.0005: größte Abweichung
# Deutung: Bei großem n und kleinem p ist die Poissonverteilung eine sehr gute Näherung.


# ============================================================
# Aufgabe 5: Welche Verteilung passt?
# ============================================================

# a) 30 Pakete, jedes kommt unabhängig mit Wahrscheinlichkeit 0,1 beschädigt an. Genau 2 beschädigt?
#    Feste Zahl unabhängiger Versuche mit gleichem p: Binomialverteilung
dbinom(2, 30, 0.1)                         # 0.2277

# b) Von 25 Personen studieren 10 DSM. Vier werden ausgelost. Genau 2 aus DSM?
#    Ziehen ohne Zurücklegen aus einer kleinen Gruppe: hypergeometrische Verteilung
dhyper(2, 10, 15, 4)                       # 0.3735

# c) Im Mittel gehen 6 Bestellungen pro Stunde ein. Mehr als 10 in einer Stunde?
#    Anzahl von Ereignissen in einem Zeitraum: Poissonverteilung
1 - ppois(10, 6)                           # 0.0426

# d) Zehn Fragen mit je vier Antworten, alles geraten. Mindestens 5 richtig?
#    Binomialverteilung mit p = 1/4
1 - pbinom(4, 10, 0.25)                    # 0.0781


# ============================================================
# Aufgabe 6 (freiwillig): Quantile helfen beim Planen
# ============================================================

# Im Mittel 6 Bestellungen pro Stunde (Poisson). Wie viele muss das Team schaffen,
# damit es in mindestens 95 % der Stunden reicht?
qpois(0.95, 6)                             # 10
ppois(c(9, 10), 6)                         # 0.9161  0.9574: 9 reicht nicht, 10 reicht
# Deutung: Das Quantil ist der kleinste Wert k mit P(X <= k) >= 0,95. Das Mittel von 6 zu planen
# wäre zu knapp: Mehr als 6 Bestellungen kommen oft vor.
1 - ppois(6, 6)                            # 0.3937
