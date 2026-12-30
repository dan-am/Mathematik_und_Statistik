# Lösung zu „Übungsaufgaben in R“: Simulation von Verteilungen
# Angewandte Mathematik und Statistik (AMS02), zu den Abschnitten VI und VII
# Tipp: Lege für deine Lösung eine eigene Skriptdatei an.

n <- 100      # erster Durchlauf mit 100 Zufallsvariablen
# n <- 1e4    # zweiter Durchlauf mit 10.000 Zufallsvariablen

# a) Gleichverteilung auf [0; 1]
set.seed(123)
unif1 <- runif(n, 0, 1)
hist(unif1, prob = TRUE, main = "a) Gleichverteilung auf [0; 1]", xlab = "x", ylab = "Dichte")
curve(dunif(x, 0, 1), add = TRUE, col = "red", lwd = 2)

# b) Standardnormalverteilung
set.seed(123)
norm1 <- rnorm(n, mean = 0, sd = 1)
hist(norm1, prob = TRUE, main = "b) Standardnormalverteilung", xlab = "x", ylab = "Dichte")
curve(dnorm(x, mean = 0, sd = 1), add = TRUE, col = "red", lwd = 2)

# Zusatz zu b): Normalverteilung mit sigma = 2, zum Vergleich die Dichte von N(3; 1)
set.seed(123)
norm2 <- rnorm(n, mean = 0, sd = 2)
hist(norm2, prob = TRUE, main = "Normalverteilung mit mu = 0 und sigma = 2",
     xlab = "x", ylab = "Dichte")
curve(dnorm(x, mean = 0, sd = 2), add = TRUE, col = "blue", lwd = 2)
curve(dnorm(x, mean = 3, sd = 1), add = TRUE, col = "darkgreen", lwd = 2)

# c) t-Verteilung mit 10 Freiheitsgraden; zum Vergleich die Standardnormalverteilung (rot)
#    und die t-Verteilung mit 100 Freiheitsgraden (grün)
set.seed(123)
t10 <- rt(n, df = 10)
hist(t10, prob = TRUE, nclass = 40, main = "c) t-Verteilung mit 10 Freiheitsgraden",
     xlab = "x", ylab = "Dichte")
curve(dt(x, df = 10), add = TRUE, col = "blue", lwd = 2, lty = 4)
curve(dnorm(x), add = TRUE, col = "red", lwd = 2, lty = 3)
curve(dt(x, df = 100), add = TRUE, col = "darkgreen", lwd = 2, lty = 4)

# d) Chi-Quadrat-Verteilung mit 10 Freiheitsgraden
set.seed(123)
chi10 <- rchisq(n, df = 10)
hist(chi10, prob = TRUE, main = "d) Chi-Quadrat-Verteilung mit 10 Freiheitsgraden",
     xlab = "x", ylab = "Dichte")
curve(dchisq(x, df = 10), add = TRUE, col = "red", lwd = 2)

# e) Alle Verteilungen aus Abschnitt VII mit den Parametern der R-Beispiele 2 bis 7:
#    Kennzahlen von je 10.000 simulierten Werten und die theoretischen Werte
set.seed(123)
m <- 10000
simuliert <- list(
  "Binomial (n = 50, p = 0,9)"              = rbinom(m, size = 50, prob = 0.9),
  "Hypergeometrisch (N = 40, K = 5, n = 4)" = rhyper(m, 5, 35, 4),
  "Poisson (lambda = 3)"                    = rpois(m, lambda = 3),
  "Stetig gleichverteilt auf [0; 30]"       = runif(m, min = 0, max = 30),
  "Standardnormal"                          = rnorm(m, mean = 0, sd = 1),
  "Exponential (lambda = 0,5)"              = rexp(m, rate = 0.5))
theorie <- rbind(
  c(50 * 0.9, 50 * 0.9 * 0.1),                        # Binomial: n p und n p (1 - p)
  c(4 * 5 / 40, 4 * (5 / 40) * (35 / 40) * (36 / 39)), # hypergeometrisch
  c(3, 3),                                            # Poisson: lambda und lambda
  c(15, 30^2 / 12),                                   # Gleichverteilung: (a + b) / 2 und (b - a)^2 / 12
  c(0, 1),                                            # Standardnormal
  c(2, 4))                                            # Exponential: 1 / lambda und 1 / lambda^2
kennzahlen <- t(sapply(simuliert, function(x)
  c(Mittelwert = mean(x), Median = median(x), Varianz = var(x), "Quantil 0,9" = unname(quantile(x, 0.9, type = 2)))))
cbind(round(kennzahlen, 3), "E(X)" = theorie[, 1], "Var(X)" = round(theorie[, 2], 3))
# Mittelwert und Varianz der Simulation liegen nah an den theoretischen Werten.
# var() teilt durch n - 1; bei 10.000 Werten ist der Unterschied zur Division durch n vernachlässigbar.
# Das Quantil rechnet mit type = 2.
