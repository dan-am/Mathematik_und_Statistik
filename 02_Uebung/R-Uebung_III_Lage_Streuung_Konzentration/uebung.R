# R-Übung III: Lage, Streuung, Konzentration
# Gerüst zum Ausfüllen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Lagemaße, geometrisches Mittel, Streuungsmaße, Boxplot, Lorenzkurve und Gini-Koeffizient
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter).
# - An jeder Stelle mit „# TODO“ ergänzt du Code; auskommentierte Befehle aktivierst du,
#   indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung jeweils als Kommentar unter dem Code.
#
# Definitionen in dieser Übung:
# - Quantile: quantile(x, p, type = 2)
# - Varianz deskriptiv mit 1/n: mean((x - mean(x))^2); var() und sd() teilen durch n − 1
# - Gini-Koeffizient normiert
# Für diese Übung brauchst du keine Daten-Dateien und keine Zusatzpakete.

navy <- "#173B64"
akzent <- "#3792A6"

# Zehn Tagesrenditen eines Fonds in % (fiktiv)
r <- c(-1.2, -0.6, 0.1, 0.1, 0.4, 0.6, 0.8, 1.2, 1.6, 6.7)


# ============================================================
# Aufgabe 1: Lagemaße
# ============================================================

# a) Arithmetisches Mittel und Median
n <- length(r)
mean(r)
# TODO: Mittel ohne den Ausreißer 6,7 (Tipp: r[-10] oder r[r < 5])
# TODO: median(r) und sort(r)

# b) Quantile mit type = 2
p <- c(0.05, 0.2, 0.25, 0.5, 0.75, 0.8)
# TODO: quantile(r, probs = p, type = 2)
# TODO: quantile(r, probs = c(0.25, 0.75)) ohne type; was ist anders?

# c) Modus
tab <- table(r)
# TODO: names(tab)[tab == max(tab)]
# Deutung: Lageregel Modus < Median < Mittel?

# d) Streaming-Abos von 25 Personen als Häufigkeitstabelle (fiktiv)
a <- 0:4                 # Anzahl Abos a_j
H <- c(4, 9, 7, 3, 2)    # Anzahl Personen H_j
# TODO: Mittel als sum(a * H) / sum(H); Kontrolle mit weighted.mean(a, H)
abos <- rep(a, times = H)    # Urliste aus der Tabelle zurückgewinnen
# TODO: median(abos) und Modus
# TODO: Zufriedenheit von 250 Personen: zufrieden <- rep(1:5, times = c(20, 35, 60, 90, 45)); Median?


# ============================================================
# Aufgabe 2: Geometrisches Mittel für Wachstumsfaktoren
# ============================================================

# a) Nutzerzahl einer App in Tausend, Januar bis April (fiktiv)
nutzer <- c(640, 800, 920, 690)
q <- nutzer[-1] / nutzer[-length(nutzer)]
# TODO: x_geom <- prod(q)^(1 / length(q))
# TODO: mit (690 / 640)^(1 / 3) und mean(q) vergleichen
# TODO: Probe: 640 * x_geom^3 und 640 * mean(q)^3
# Deutung:

# b) Anlage A mit 2 %, 6 % und 10 % Zinsen; Start 1.000 Euro (fiktiv)
zins_A <- c(2, 6, 10) / 100
# TODO: Endvermögen von A und von B (5,97 % in jedem Jahr)
# TODO: mittlere Verzinsung von A geometrisch und arithmetisch; welche Anlage ist besser?


# ============================================================
# Aufgabe 3: Streuungsmaße
# ============================================================

# a) TODO: Spannweite mit diff(range(r)); Quartilsabstand mit IQR(r, type = 2)

# b) Varianz und Standardabweichung mit 1/n
s2 <- mean((r - mean(r))^2)
s2
# TODO: Verschiebungssatz mean(r^2) - mean(r)^2
# TODO: s, var(r), sd(r) und (n - 1) / n * var(r)
# TODO: eigene Funktionen schreiben:
var_n <- function(x) NA   # TODO: ersetzen
sd_n <- function(x) NA    # TODO: ersetzen

# c) TODO: Varianz der Abos aus der Häufigkeitstabelle: sum((a - x_quer)^2 * H / sum(H))

# d) Variationskoeffizient: Schlusskurse zweier Aktien an fünf Tagen in Euro (fiktiv)
aktie_A <- c(812, 820, 808, 815, 820)
aktie_B <- c(46, 50, 47, 52, 45)
# TODO: Mittel, s², s und v = s / Mittel für beide Aktien; welche schwankt relativ stärker?


# ============================================================
# Aufgabe 4: Boxplot und Ausreißer
# ============================================================

# a) TODO: fivenum(r), Zäune Q_0,25 − 1,5 · IQR und Q_0,75 + 1,5 · IQR
# boxplot(r, horizontal = TRUE, col = akzent, xlab = "Tagesrendite in %")

# b) Lieferzeiten zweier Paketdienste in Tagen (fiktiv)
dienst_A <- c(2, 3, 2, 4, 3, 2, 3, 5, 3, 2, 4, 3, 2, 3, 4)
dienst_B <- c(2, 2, 3, 2, 3, 2, 4, 2, 3, 2, 3, 2, 2, 11, 14)
# TODO: Mittelwerte und Mediane vergleichen; welcher Dienst ist schneller?
# boxplot(list(A = dienst_A, B = dienst_B), horizontal = TRUE, xlab = "Lieferzeit in Tagen")
# Deutung: Was machst du mit den auffälligen Werten?


# ============================================================
# Aufgabe 5: Lorenzkurve, Gini-Koeffizient und Konzentrationsrate
# ============================================================

# a) Monatsumsatz von sechs Filialen in 1.000 Euro (fiktiv)
filialen <- c(40, 125, 25, 85, 50, 75)
x_sort <- sort(filialen)
m <- length(x_sort)
# TODO: u <- (1:m) / m
# TODO: v <- cumsum(x_sort) / sum(x_sort)
# plot(c(0, u), c(0, v), type = "b", asp = 1, xlim = c(0, 1), ylim = c(0, 1),
#      xlab = "Anteil der Filialen u", ylab = "Anteil am Umsatz v")
# abline(0, 1, lty = 2)

# b) Gini-Koeffizient mit u_0 = v_0 = 0
# u0 <- c(0, u)
# v0 <- c(0, v)
# summe <- sum((u0[-1] + u0[-(m + 1)]) * (v0[-1] - v0[-(m + 1)]))
# TODO: G <- m / (m - 1) * (summe - 1)   (Ergebnis: 0,33)

# c) TODO: Konzentrationsraten CR_1 und CR_2, Tipp: sort(filialen, decreasing = TRUE)

# d) Umsätze von acht Anbietern auf einem Markt in Mio. Euro (fiktiv)
umsatz <- c(120, 20, 15, 10, 60, 5, 10, 10)
# TODO: Gini-Koeffizient und CR_3; Tipp: Schreib dir für b) eine Funktion gini_norm(x).


# ============================================================
# Aufgabe 6 (freiwillig): eine eigene Funktion für alle Kennzahlen
# ============================================================

# TODO: kennzahlen <- function(x) { ... } mit n, Mittel, Median, Quartilen (type = 2),
#       Spannweite, IQR, s² (1/n), s und v; Rückgabe als benannter Vektor c(n = ..., ...)
# Tore einer Mannschaft in 34 Spielen (fiktiv)
tore <- c(1, 6, 3, 0, 0, 3, 1, 2, 1, 1, 1, 1, 2, 0, 0, 2, 3,
          0, 1, 1, 1, 3, 2, 0, 1, 4, 3, 2, 2, 1, 3, 3, 1, 1)
# TODO: kennzahlen(tore) und kennzahlen(r); wann ist v sinnvoll?
