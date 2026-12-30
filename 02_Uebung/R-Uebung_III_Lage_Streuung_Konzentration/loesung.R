# R-Übung III: Lage, Streuung, Konzentration
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Lagemaße, geometrisches Mittel, Streuungsmaße, Boxplot, Lorenzkurve und Gini-Koeffizient
#
# Definitionen in dieser Übung:
# - Quantile: quantile(x, p, type = 2)
# - Varianz deskriptiv mit 1/n: mean((x - mean(x))^2); var() und sd() teilen durch n − 1
# - Gini-Koeffizient normiert, von Hand berechnet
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
mean(r)                  # 0.97
mean(r[-10])             # 0.3333: ohne den Ausreißer 6,7
median(r)                # 0.5
sort(r)                  # geordnete Werte x[1], …, x[10]
# Deutung: Ein einziger großer Wert zieht das Mittel von 0,33 auf 0,97.
# Der Median ändert sich kaum (0,4 statt 0,5), er ist robust gegenüber Ausreißern.

# b) Quantile mit type = 2
p <- c(0.05, 0.2, 0.25, 0.5, 0.75, 0.8)
quantile(r, probs = p, type = 2)    # −1.2  −0.25  0.1  0.5  1.2  1.4
quantile(r, probs = c(0.25, 0.75))  # Voreinstellung type = 7: 0.1 und 1.1
# Deutung: Die Voreinstellung von R interpoliert zwischen den Werten. Mit type = 2
# ist ein Quantil immer ein beobachteter Wert oder das Mittel zweier benachbarter Werte.

# c) Modus: häufigste Ausprägung
tab <- table(r)
tab
names(tab)[tab == max(tab)]         # "0.1": kommt als einziger Wert zweimal vor
# Lageregel für rechtsschiefe Daten: Modus < Median < Mittel, hier 0,1 < 0,5 < 0,97.

# d) Mittel, Median und Modus aus einer Häufigkeitstabelle: Streaming-Abos von 25 Personen (fiktiv)
a <- 0:4                 # Anzahl Abos a_j
H <- c(4, 9, 7, 3, 2)    # Anzahl Personen H_j
sum(a * H) / sum(H)      # 1.6
sum(a * H / sum(H))      # 1.6, dasselbe mit h_j
weighted.mean(a, H)      # 1.6, fertige Funktion
abos <- rep(a, times = H)    # Urliste zurückgewinnen: 0, 0, 0, 0, 1, …, 4
median(abos)             # 1
a[which.max(H)]          # Modus 1
# Zufriedenheit von 250 Personen auf einer Skala von 1 bis 5: Median aus der Häufigkeitstabelle
zufrieden <- rep(1:5, times = c(20, 35, 60, 90, 45))
median(zufrieden)        # 4
cumsum(c(20, 35, 60, 90, 45))    # 20 55 115 205 250: Positionen 125 und 126 liegen bei Stufe 4

# ============================================================
# Aufgabe 2: Geometrisches Mittel für Wachstumsfaktoren
# ============================================================

# a) Nutzerzahl einer App in Tausend, Januar bis April (fiktiv)
nutzer <- c(640, 800, 920, 690)
q <- nutzer[-1] / nutzer[-length(nutzer)]
q                                   # 1.25 1.15 0.75
x_geom <- prod(q)^(1 / length(q))
x_geom                              # 1.0254
(690 / 640)^(1 / 3)                 # 1.0254, Kurzweg über Start- und Endwert
exp(mean(log(q)))                   # 1.0254, dritter Weg über Logarithmen
x_geom - 1                          # 0.0254: im Mittel 2,54 % mehr pro Monat
mean(q)                             # 1.05: täuscht ein Wachstum von 5 % vor
640 * x_geom^3                      # 690: trifft den Endwert
640 * mean(q)^3                     # 740.88: verfehlt den Endwert
# Deutung: Faktoren wirken multiplikativ. Nur das geometrische Mittel führt vom Start- zum Endwert.

# b) Zwei Geldanlagen über drei Jahre, Start 1.000 Euro (fiktiv)
zins_A <- c(2, 6, 10) / 100
faktor_A <- 1 + zins_A
1000 * prod(faktor_A)               # 1189.32 Euro
1000 * 1.0597^3                     # 1190.01 Euro für Anlage B mit 5,97 % in jedem Jahr
prod(faktor_A)^(1 / 3) - 1          # 0.0595: mittlere Verzinsung von A, 5,95 %
mean(zins_A)                        # 0.06: arithmetisch 6,00 %, scheinbar mehr als B
# Deutung: Das arithmetische Mittel der Zinssätze spricht für A (6,00 % > 5,97 %),
# das Endvermögen aber für B. Das geometrische Mittel (5,95 % < 5,97 %) ordnet richtig.

# ============================================================
# Aufgabe 3: Streuungsmaße
# ============================================================

# a) Spannweite und Quartilsabstand
diff(range(r))                      # 7.9
q_r <- quantile(r, c(0.25, 0.75), type = 2)
q_r[2] - q_r[1]                     # 1.1
IQR(r, type = 2)                    # 1.1; IQR() rechnet ohne type mit type = 7 (1.0)

# b) Varianz und Standardabweichung mit 1/n
s2 <- mean((r - mean(r))^2)
s2                                  # 4.2461
mean(r^2) - mean(r)^2               # 4.2461, Verschiebungssatz
s <- sqrt(s2)
s                                   # 2.0606
var(r)                              # 4.7179: Teiler n − 1
sd(r)                               # 2.1721
(n - 1) / n * var(r)                # 4.2461: zurückgerechnet auf den Teiler n
# Eigene Funktionen:
var_n <- function(x) mean((x - mean(x))^2)
sd_n <- function(x) sqrt(var_n(x))
var_n(r)
sd_n(r)
# Deutung: Eine Tagesrendite weicht typischerweise um rund 2,1 Prozentpunkte vom Mittel ab.
# var() und sd() liefern hier gut 11 % bzw. 5 % mehr, weil sie durch 9 statt durch 10 teilen.

# c) Varianz aus der Häufigkeitstabelle der Abos
x_quer <- sum(a * H) / sum(H)
sum((a - x_quer)^2 * H / sum(H))    # 1.28
var_n(abos)                         # 1.28, dasselbe aus der Urliste

# d) Variationskoeffizient: Schlusskurse zweier Aktien an fünf Tagen in Euro (fiktiv)
aktie_A <- c(812, 820, 808, 815, 820)
aktie_B <- c(46, 50, 47, 52, 45)
round(c(mittel = mean(aktie_A), s2 = var_n(aktie_A), s = sd_n(aktie_A),
        v = sd_n(aktie_A) / mean(aktie_A)), 4)
# mittel 815, s2 21.6, s 4.6476, v 0.0057
round(c(mittel = mean(aktie_B), s2 = var_n(aktie_B), s = sd_n(aktie_B),
        v = sd_n(aktie_B) / mean(aktie_B)), 4)
# mittel 48, s2 6.8, s 2.6077, v 0.0543
# Deutung: B hat die kleinere Standardabweichung, schwankt aber relativ zum Kursniveau fast
# zehnmal so stark wie A (5,43 % gegen 0,57 %).
# Für die Tagesrenditen wäre v sinnlos: Renditen können negativ sein, das Mittel liegt nahe 0.


# ============================================================
# Aufgabe 4: Boxplot und Ausreißer
# ============================================================

# a) Fünf-Punkte-Zusammenfassung und Zäune
fivenum(r)                          # −1.2  0.1  0.5  1.2  6.7
iqr <- IQR(r, type = 2)
unname(q_r[1] - 1.5 * iqr)          # −1.55: unterer Zaun
unname(q_r[2] + 1.5 * iqr)          # 2.85: oberer Zaun
r[r < q_r[1] - 1.5 * iqr | r > q_r[2] + 1.5 * iqr]   # 6.7
boxplot.stats(r)$out                # 6.7, so markiert auch boxplot()
boxplot(r, horizontal = TRUE, col = akzent, xlab = "Tagesrendite in %",
        main = "Zehn Tagesrenditen")

# b) Lieferzeiten zweier Paketdienste in Tagen, je n = 15 (fiktiv)
dienst_A <- c(2, 3, 2, 4, 3, 2, 3, 5, 3, 2, 4, 3, 2, 3, 4)
dienst_B <- c(2, 2, 3, 2, 3, 2, 4, 2, 3, 2, 3, 2, 2, 11, 14)
c(mean(dienst_A), mean(dienst_B))       # 3.0  3.8
c(median(dienst_A), median(dienst_B))   # 3  2
boxplot(list(A = dienst_A, B = dienst_B), horizontal = TRUE, col = c(akzent, "grey85"),
        xlab = "Lieferzeit in Tagen", main = "Zwei Paketdienste")
boxplot.stats(dienst_B)$out             # 11 und 14
mean(dienst_B[dienst_B < 10])           # 2.4615: ohne die beiden Ausreißer
# Deutung: Nach dem Mittel ist A schneller (3,0 gegen 3,8 Tage), nach dem Median B (2 gegen 3 Tage).
# Zwei verspätete Pakete verschieben das Mittel von B. Die Ausreißer sind zu prüfen: Erfassungsfehler oder
# echte Verspätungen? Nur nachweisliche Fehler korrigiert man, echte Werte bleiben in den Daten.
# Wem ein seltenes, aber sehr spätes Paket mehr schadet, der wählt trotzdem A.

# ============================================================
# Aufgabe 5: Lorenzkurve, Gini-Koeffizient und Konzentrationsrate
# ============================================================

# a) Monatsumsatz von sechs Filialen in 1.000 Euro (fiktiv)
filialen <- c(40, 125, 25, 85, 50, 75)
x_sort <- sort(filialen)
m <- length(x_sort)
u <- (1:m) / m                      # Anteil an den Merkmalsträgern
v <- cumsum(x_sort) / sum(x_sort)   # Anteil an der Merkmalssumme
round(data.frame(i = 1:m, x = x_sort, S = cumsum(x_sort), u, v), 4)
# v: 0.0625 0.1625 0.2875 0.4750 0.6875 1.0000

plot(c(0, u), c(0, v), type = "n", asp = 1, xlim = c(0, 1), ylim = c(0, 1),
     xlab = "Anteil der Filialen u", ylab = "Anteil am Umsatz v",
     main = "Lorenzkurve der Umsätze")
polygon(c(0, u, 0), c(0, v, 0), col = adjustcolor(akzent, alpha.f = 0.3), border = NA)  # Fläche L
abline(0, 1, lty = 2)                                       # Diagonale: gleichmäßige Aufteilung
lines(c(0, u), c(0, v), type = "b", pch = 19, col = navy)   # Lorenzkurve
# Deutung: Die umsatzschwächere Hälfte der Filialen (u = 0,5) erzielt nur 29 % des Umsatzes (v = 0,2875).

# b) Gini-Koeffizient, normiert, mit u_0 = v_0 = 0
u0 <- c(0, u)
v0 <- c(0, v)
summe <- sum((u0[-1] + u0[-(m + 1)]) * (v0[-1] - v0[-(m + 1)]))
summe                               # 1.275
G <- m / (m - 1) * (summe - 1)
G                                   # 0.33
# Als Funktion für beliebige Daten:
gini_norm <- function(x) {
  x <- sort(x)
  n <- length(x)
  u <- c(0, (1:n) / n)
  v <- c(0, cumsum(x) / sum(x))
  n / (n - 1) * (sum((u[-1] + u[-(n + 1)]) * (v[-1] - v[-(n + 1)])) - 1)
}
gini_norm(filialen)                 # 0.33
gini_norm(c(50, 50, 50, 50))        # 0: gleichmäßige Aufteilung
gini_norm(c(0, 0, 0, 200))          # 1: maximale Konzentration
# Deutung: mäßige Konzentration der Umsätze, deutlich ungleich, aber weit von 1 entfernt.

# c) Konzentrationsrate: Anteil der g größten Filialen am Gesamtumsatz
cr <- function(x, g) sum(sort(x, decreasing = TRUE)[1:g]) / sum(x)
cr(filialen, 1)                     # 0.3125
cr(filialen, 2)                     # 0.525
1 - v[m - 2]                        # 0.525: an der Lorenzkurve abgelesen, 1 − v_4
# Deutung: Die zwei größten der sechs Filialen erzielen 52,5 % des Umsatzes.

# d) Umsätze von acht Anbietern auf einem Markt in Mio. Euro (fiktiv)
umsatz <- c(120, 20, 15, 10, 60, 5, 10, 10)
gini_norm(umsatz)                   # 0.6229
cr(umsatz, 3)                       # 0.8
# Deutung: Der Markt ist stärker konzentriert als die Umsätze der Filialen (0,62 gegen 0,33).
# Die drei größten Anbieter vereinen 80 % des Marktvolumens.


# ============================================================
# Aufgabe 6 (freiwillig): eine eigene Funktion für alle Kennzahlen
# ============================================================

kennzahlen <- function(x) {
  q <- quantile(x, c(0.25, 0.5, 0.75), type = 2)
  s2 <- mean((x - mean(x))^2)
  c(n = length(x), mittel = mean(x), median = unname(q[2]),
    Q_025 = unname(q[1]), Q_075 = unname(q[3]), spannweite = diff(range(x)),
    IQR = unname(q[3] - q[1]), s2 = s2, s = sqrt(s2), v = sqrt(s2) / mean(x))
}
round(kennzahlen(r), 4)             # v = 2.12 ist hier ohne Aussage: Renditen können negativ sein.

# Tore einer Mannschaft in 34 Spielen (fiktiv)
tore <- c(1, 6, 3, 0, 0, 3, 1, 2, 1, 1, 1, 1, 2, 0, 0, 2, 3,
          0, 1, 1, 1, 3, 2, 0, 1, 4, 3, 2, 2, 1, 3, 3, 1, 1)
round(kennzahlen(tore), 4)          # Mittel 1.6471, s2 1.7578, s 1.3258, v 0.8050
table(tore)                         # 6 13 6 7 1 1: Null bis vier Tore und einmal sechs
# Deutung: Im Mittel 1,65 Tore pro Spiel; die Standardabweichung (1,33) ist fast so groß
# wie das Mittel (v = 0,80), die Torzahl schwankt also stark von Spiel zu Spiel.
# Der Variationskoeffizient ist hier zulässig: Anzahlen haben einen natürlichen Nullpunkt.
# Regel für alle Rechnungen: mit allen Stellen rechnen, erst das Ergebnis runden.
