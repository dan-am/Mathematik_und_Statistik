# R-Übung IV: Zusammenhang zweier Merkmale
# Gerüst zum Ausfüllen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Kontingenztafel, Chi-Quadrat und C*, Korrelation, Rangkorrelation
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter).
# - An jeder Stelle mit „# TODO“ ergänzt du Code; auskommentierte Befehle aktivierst du,
#   indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung als Kommentar. Achtung: Zusammenhangsmaße beschreiben Häufigkeiten,
#   keine Ursachen. Schreib also „geht einher mit“, nicht „bewirkt“.
#
# Definitionen in dieser Übung:
# - Chi-Quadrat ohne Yates-Korrektur: chisq.test(tafel, correct = FALSE)
# - Kovarianz deskriptiv mit 1/n; cov() teilt durch n − 1
#
# Daten: newsletter.csv (200 Personen, Newsletter und Kauf im letzten Monat, fiktiv), sonst im Skript.
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location; in Posit Cloud die CSV-Datei in denselben Ordner hochladen).

navy <- "#173B64"
akzent <- "#3792A6"


# ============================================================
# Aufgabe 1: Kontingenztafel und bedingte Verteilungen
# ============================================================

# a) Urliste einlesen und Kontingenztafel bilden
kunden <- read.csv("newsletter.csv", fileEncoding = "UTF-8")
head(kunden)
tafel <- table(Newsletter = kunden$newsletter, Kauf = kunden$kauf)
tafel
# TODO: addmargins(tafel); n <- sum(tafel)

# b) TODO: relative Häufigkeiten h_jk mit prop.table(tafel), mit Rändern

# c) Bedingte Verteilungen
# TODO: prop.table(tafel, margin = 1)   Was steht in jeder Zeile?
# TODO: prop.table(tafel, margin = 2)   Was steht in jeder Spalte?
# Grafik (aktivieren, wenn c) fertig ist):
# anteile <- rbind(prop.table(tafel, margin = 1), alle = prop.table(colSums(tafel)))
# barplot(t(anteile), col = c(akzent, navy), ylab = "Anteil", legend.text = colnames(anteile),
#         main = "Kauf nach Newsletter", xlim = c(0, 5))

# d) Empirische Unabhängigkeit? Vergleiche h_11 mit h_1. · h_.1
h <- prop.table(tafel)
# TODO:
# Deutung:


# ============================================================
# Aufgabe 2: Erwartete Häufigkeiten, Chi-Quadrat und C*
# ============================================================

# a) Erwartete Häufigkeiten H^e_jk = H_j. · H_.k / n
# TODO: erwartet <- outer(rowSums(tafel), colSums(tafel)) / n

# b) Chi-Quadrat
# TODO: chi2 <- sum((tafel - erwartet)^2 / erwartet)
# TODO: Vergleich mit chisq.test(tafel, correct = FALSE)$statistic und $expected
# TODO: Was liefert chisq.test(tafel) ohne correct = FALSE?

# c) Normierter Kontingenzkoeffizient C* mit M = min(J, K)
# TODO: C_stern <- sqrt(chi2 / (n + chi2)) * sqrt(M / (M - 1))
# TODO: Funktion c_stern(tafel) schreiben; was passiert mit Chi-Quadrat und C* bei 2 * tafel?

# d) Altersgruppe und bevorzugter Kanal, n = 240 (fiktiv)
kanal <- matrix(c(48, 10,  2,
                  30, 28, 12,
                  10, 30, 25,
                   2, 13, 30), nrow = 4, byrow = TRUE,
                dimnames = list(Alter = c("18 bis 29", "30 bis 44", "45 bis 59", "ab 60"),
                                Kanal = c("Social Media", "Suche", "Newsletter")))
addmargins(kanal)
# TODO: erwartete Häufigkeiten, Chi-Quadrat und C* (Ergebnis: 101,70 und 0,6682)
# TODO: Welches Feld trägt am meisten zu Chi-Quadrat bei?

# ============================================================
# Aufgabe 3: Streudiagramm, Kovarianz und Korrelation
# ============================================================

# a) Zehn Lieferwagen: Alter in Jahren, Reparaturkosten im Jahr in 100 Euro (fiktiv)
alter <- c(1, 2, 3, 3, 4, 5, 6, 7, 9, 10)
kosten <- c(2.5, 8, 13.5, 8.5, 15, 14.5, 20, 22.5, 24.5, 26)
# plot(alter, kosten, pch = 19, col = navy,
#      xlab = "Alter in Jahren", ylab = "Reparaturkosten in 100 Euro")
# TODO: Mittelwerte als gestrichelte Linien einzeichnen: abline(v = ..., h = ..., lty = 2)

# b) Kovarianz mit 1/n und Korrelation
cov_n <- function(x, y) NA   # TODO: ersetzen durch mean((x - mean(x)) * (y - mean(y)))
# TODO: cov_n(alter, kosten) mit cov(alter, kosten) vergleichen
# TODO: r von Hand als s_xy / (s_x * s_y) und mit cor(alter, kosten)
# Deutung:

# c) Zwei Fonds: monatliche Wertänderung in %, sechs Monate (fiktiv)
fonds_A <- c(2.0, -6.5, -3.0, 5.5, -1.0, 3.0)
fonds_B <- c(1.0, -5.0, -4.0, 4.5, 0.5, -1.5)
# TODO: Streudiagramm, Kovarianz mit 1/n, Korrelation (Ergebnis: 11,04 und 0,865)
# Deutung, ohne Kausalaussage:


# ============================================================
# Aufgabe 4: Rangkorrelation nach Spearman und Grenzen von r
# ============================================================

# a) Sechs Cafés, bewertet nach Service und Essen, ordinal (fiktiv)
stufen <- c("sehr gut", "gut", "befriedigend", "ausreichend")
service <- factor(c("sehr gut", "gut", "gut", "befriedigend", "befriedigend", "ausreichend"), levels = stufen, ordered = TRUE)
essen <- factor(c("gut", "sehr gut", "gut", "befriedigend", "ausreichend", "ausreichend"), levels = stufen, ordered = TRUE)
service_num <- as.integer(service)    # Position in der Rangfolge
essen_num <- as.integer(essen)
# TODO: rank(service_num) und rank(essen_num); wie behandelt rank() Bindungen?
# TODO: cor(rank(...), rank(...)) und cor(service_num, essen_num, method = "spearman")
# TODO: vereinfachte Formel 1 - 6 * sum(d^2) / (n * (n^2 - 1)); warum weicht sie ab?

# b) y = x²
x <- seq(-3, 3, by = 0.5)
y <- x^2
# TODO: Streudiagramm, cor(x, y) und Spearman; was folgt aus r = 0?

# c) Monoton, aber gekrümmt
x2 <- 1:10
y2 <- exp(x2 / 2)
# TODO: Pearson und Spearman vergleichen


# ============================================================
# Aufgabe 5 (freiwillig): zwei Würfel
# ============================================================

wuerfe <- expand.grid(X = 1:6, Y = 1:6)   # alle 36 Ergebnisse
# TODO: a) Sind X und Y empirisch unabhängig? Vergleiche prop.table(table(X, Y)) mit
#          outer(Randverteilung X, Randverteilung Y).
# TODO: b) Dasselbe für X und die Augensumme X + Y; C* berechnen
# TODO: c) h(X + Y = 4 | X = 2) und h(X = 5 | X + Y = 8) mit prop.table(..., margin = ...)
