# R-Übung II: Häufigkeitsverteilungen
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Häufigkeitstabelle, Diagramme, Klassen und Histogramm, empirische Verteilungsfunktion
#
# Daten in diesem Ordner (CSV, Trennzeichen Komma, Dezimalpunkt), alle fiktiv:
#   zahlungsart.csv    Zahlungsart von 240 Bestellungen eines Online-Shops
#   bestellwerte.csv   Bestellwert von 36 Bestellungen in Euro
#   bewerbungen.csv    30 Bewerbungen mit Testnote (1 bis 5) und Praxiserfahrung in Jahren
# Arbeitsverzeichnis: der Ordner dieser Datei. In RStudio: Session > Set Working Directory >
# To Source File Location. In Posit Cloud die CSV-Dateien in denselben Ordner hochladen.

navy <- "#173B64"
akzent <- "#3792A6"


# ============================================================
# Aufgabe 1: Daten einlesen und Häufigkeitstabelle
# ============================================================

# a) Einlesen und ansehen
bestellungen <- read.csv("zahlungsart.csv", fileEncoding = "UTF-8")
head(bestellungen)        # die ersten sechs Zeilen der Urliste
str(bestellungen)         # 240 Beobachtungen, zwei Spalten
nrow(bestellungen)        # n = 240
# Merkmalsträger: Bestellungen; Merkmal: Zahlungsart; Skalenniveau: nominal.

# b) Häufigkeitstabelle
table(bestellungen$zahlungsart)   # R ordnet die Ausprägungen alphabetisch.
# Bei nominalen Merkmalen ist die Reihenfolge frei. Wir legen sie selbst fest:
v <- factor(bestellungen$zahlungsart,
            levels = c("Rechnung", "Kreditkarte", "Lastschrift", "Wallet", "anderes"))
H <- table(v)            # absolute Häufigkeiten H_j: 96 60 48 24 12
h <- prop.table(H)       # relative Häufigkeiten h_j = H_j / n
H
round(h, 4)              # 0.40 0.25 0.20 0.10 0.05

# c) Kontrollen: Σ H_j = n und Σ h_j = 1
sum(H)                   # 240
sum(h)                   # 1

# Häufigkeitstabelle als Übersicht
tabelle <- data.frame(H_j = as.vector(H), h_j = round(as.vector(h), 4), row.names = names(H))
tabelle
# Deutung: 96 von 240 Bestellungen (40 %) werden auf Rechnung bezahlt, ein Viertel mit Kreditkarte.

# ============================================================
# Aufgabe 2: Säulen- und Kreisdiagramm
# ============================================================

# a) Säulendiagramm mit absoluten und mit relativen Häufigkeiten
barplot(H, col = akzent, main = "Zahlungsart (n = 240)",
        ylab = "absolute Häufigkeit")
barplot(h, col = akzent, main = "Zahlungsart (n = 240)",
        ylab = "relative Häufigkeit")
# Beide Bilder sehen gleich aus, nur die Achse ändert sich (bis 96 bzw. bis 0,4).

# b) Nach Häufigkeit sortiert: bei nominalen Merkmalen erlaubt und oft übersichtlicher
barplot(sort(H, decreasing = TRUE), col = akzent, ylab = "absolute Häufigkeit")

# c) Kreisdiagramm: Winkel = h_j · 360°
winkel <- h * 360
round(winkel, 1)         # 144  90  72  36  18 Grad
sum(winkel)              # 360
# Beschriftung mit Dezimalkomma: format(..., decimal.mark = ",")
prozent <- format(round(100 * as.vector(h), 1), nsmall = 1, decimal.mark = ",")
pie(H, labels = paste0(names(H), " (", prozent, " %)"),
    col = c(navy, akzent, "#7FB8C6", "#B9D8E0", "grey85"),
    main = "Zahlungsart (n = 240)")
# Deutung: Im Kreisdiagramm sieht man sofort, dass Rechnung und Kreditkarte zusammen fast zwei Drittel
# ausmachen. Die kleinen Anteile lassen sich im Säulendiagramm besser vergleichen.


# ============================================================
# Aufgabe 3: Klassen bilden mit cut() und Histogramm
# ============================================================

bestellwerte <- read.csv("bestellwerte.csv")
x <- bestellwerte$wert   # Bestellwert in Euro
n <- length(x)
n                        # 36
range(x)                 # 12.7 bis 160.2
sqrt(n)                  # 6: Faustregel für die Zahl der Klassen

# a) Sechs gleich breite Klassen [0, 30), [30, 60), …, [150, 180)
grenzen <- seq(0, 180, by = 30)
klasse <- cut(x, breaks = grenzen, right = FALSE)
head(data.frame(x, klasse))

# right = FALSE heißt: untere Grenze gehört dazu, obere nicht, also [b_(j-1), b_j)
cut(c(30, 60), breaks = grenzen, right = FALSE)   # 30 in [30,60), 60 in [60,90)
cut(c(30, 60), breaks = grenzen)                  # Voreinstellung: (0,30] und (30,60], nicht wie in dieser Übung

# b) Klassentabelle
H_k <- table(klasse)
h_k <- prop.table(H_k)
d_k <- diff(grenzen)                                   # Klassenbreiten d_j = 30
mitte_k <- (grenzen[-1] + grenzen[-length(grenzen)]) / 2   # Klassenmitten a_j
dichte_k <- h_k / d_k                                  # Häufigkeitsdichte h_j / d_j
klassentabelle <- data.frame(klasse = names(H_k), mitte = mitte_k, breite = d_k,
                             H_j = as.vector(H_k), h_j = round(as.vector(h_k), 4),
                             dichte = round(as.vector(dichte_k), 5))
klassentabelle
#     klasse   mitte breite H_j    h_j  dichte
#     [0,30)    15     30    6  0.1667  0.00556
#    [30,60)    45     30   14  0.3889  0.01296
#    [60,90)    75     30    8  0.2222  0.00741
#   [90,120)   105     30    4  0.1111  0.00370
#  [120,150)   135     30    3  0.0833  0.00278
#  [150,180)   165     30    1  0.0278  0.00093
sum(H_k)                 # 36: Jeder Wert liegt in genau einer Klasse.

# c) Histogramm mit Häufigkeitsdichte als Höhe
hist(x, breaks = grenzen, right = FALSE, freq = FALSE, col = akzent, border = navy,
     main = "Bestellwerte (n = 36)",
     xlab = "Bestellwert in Euro", ylab = "Häufigkeitsdichte")
# Kontrolle: hist() rechnet dieselben Zahlen wie unsere Tabelle.
hg <- hist(x, breaks = grenzen, right = FALSE, plot = FALSE)
hg$counts                                  # 6 14 8 4 3 1
all.equal(hg$density, as.vector(dichte_k)) # TRUE
sum(hg$density * d_k)                      # 1: Alle Flächen zusammen ergeben 1.
# Deutung: Am häufigsten sind Bestellungen von 30 bis unter 60 Euro (38,9 %).
# Nach rechts dünnt die Verteilung aus; wenige große Bestellungen ziehen sie lang (rechtsschief).


# ============================================================
# Aufgabe 4: Histogramm mit ungleichen Klassenbreiten
# ============================================================

grenzen2 <- c(0, 30, 45, 60, 90, 120, 180)
klasse2 <- cut(x, breaks = grenzen2, right = FALSE)
H2 <- table(klasse2)
h2 <- prop.table(H2)
d2 <- diff(grenzen2)
dichte2 <- h2 / d2
data.frame(klasse = names(H2), breite = d2, H_j = as.vector(H2),
           h_j = round(as.vector(h2), 4), dichte = round(as.vector(dichte2), 5))
#    [0,30)   30  6 0.1667 0.00556
#   [30,45)   15  5 0.1389 0.00926
#   [45,60)   15  9 0.2500 0.01667
#   [60,90)   30  8 0.2222 0.00741
#  [90,120)   30  4 0.1111 0.00370
# [120,180)   60  4 0.1111 0.00185

# Falsch und richtig nebeneinander
par(mfrow = c(1, 2))
falsch <- hist(x, breaks = grenzen2, right = FALSE, plot = FALSE)
falsch$density <- falsch$counts / n          # Höhe = h_j statt Dichte: der typische Fehler
plot(falsch, freq = FALSE, col = "grey85", border = navy,
     main = "falsch: Höhe = h_j", xlab = "Bestellwert in Euro", ylab = "h_j")
hist(x, breaks = grenzen2, right = FALSE, freq = FALSE, col = akzent, border = navy,
     main = "richtig: Höhe = h_j / d_j", xlab = "Bestellwert in Euro",
     ylab = "Häufigkeitsdichte")
par(mfrow = c(1, 1))
# Deutung: Links wirkt die breite Klasse [120, 180) mit 11,1 % viel gewichtiger als [30, 45)
# mit 13,9 %. Das täuscht, weil das Auge die Fläche liest. Rechts entspricht die Fläche dem Anteil:
# [120, 180) hat nur die Höhe 0,0019, ein Fünftel der Höhe von [30, 45).
# Hinweis: hist(..., freq = TRUE) mit ungleichen Klassen warnt „the AREAS in the plot are wrong“.


# ============================================================
# Aufgabe 5: Kumulierte Häufigkeiten und empirische Verteilungsfunktion
# ============================================================

# a) Kumulierte relative Häufigkeiten der Klassen aus Aufgabe 3
F_k <- cumsum(h_k)
round(F_k, 4)            # 0.1667 0.5556 0.7778 0.8889 0.9722 1.0000
# Deutung: 55,6 % der Bestellungen liegen unter 60 Euro (F_2 = 0,5556), 77,8 % unter 90 Euro.

# b) Empirische Verteilungsfunktion F(x): Anteil der Werte <= x
Fn <- ecdf(x)
Fn(60)                   # 0.5556
Fn(90)                   # 0.7778
Fn(49.9)                 # 0.4722: Der Wert 49,90 (Aktionspreis) kommt fünfmal vor, F springt dort um 5/36.
1 - Fn(100)              # 0.1667: 6 von 36 Bestellungen liegen über 100 Euro
plot(Fn, main = "Empirische Verteilungsfunktion der Bestellwerte",
     xlab = "Bestellwert in Euro", ylab = "F(x)", col = navy)
# Zum Vergleich die kumulierten Häufigkeiten an den Klassengrenzen
points(grenzen, c(0, F_k), col = akzent, pch = 19)
lines(grenzen, c(0, F_k), col = akzent, lty = 2)
# Deutung: F(x) ist eine Treppenfunktion von 0 bis 1 mit Sprüngen an den beobachteten Werten.
# An den Klassengrenzen stimmt sie mit den kumulierten Häufigkeiten F_j überein, weil
# kein Bestellwert genau auf einer Grenze liegt.


# ============================================================
# Aufgabe 6 (freiwillig): Bewerbungen, Testnote und Praxiserfahrung
# ============================================================

bew <- read.csv("bewerbungen.csv")
str(bew)

# a) Häufigkeiten der Testnoten; Noten sind ordinal, also darf man kumulieren.
H_note <- table(bew$note)
H_note                       # 5 8 9 5 3
round(prop.table(H_note), 4)
cumsum(prop.table(H_note))   # 0.1667 0.4333 0.7333 0.9000 1.0000
pie(H_note, labels = paste("Note", names(H_note)), col = c(navy, akzent, "#7FB8C6", "#B9D8E0", "grey85"),
    main = "Testnoten der 30 Bewerbungen")

# b) Praxiserfahrung getrennt nach Notengruppen
gruppe <- ifelse(bew$note <= 2, "Note 1 oder 2", "Note 3 bis 5")
table(gruppe, bew$praxis)
#                  0 1 2 3 4
#  Note 1 oder 2   2 5 3 2 1
#  Note 3 bis 5    6 2 7 1 1
par(mfrow = c(1, 2))
barplot(prop.table(table(factor(bew$praxis[bew$note <= 2], levels = 0:4))), col = akzent, ylim = c(0, 0.5),
        main = "Note 1 oder 2", xlab = "Jahre Praxis", ylab = "relative Häufigkeit")
barplot(prop.table(table(factor(bew$praxis[bew$note >= 3], levels = 0:4))), col = navy, ylim = c(0, 0.5),
        main = "Note 3 bis 5", xlab = "Jahre Praxis", ylab = "relative Häufigkeit")
par(mfrow = c(1, 1))
# Deutung: Mit nur 13 und 17 Personen sind die Unterschiede zwischen den Gruppen kaum belastbar.
# Relative Häufigkeiten machen die verschieden großen Gruppen vergleichbar.

# c) Fünf Gesprächstermine für Note 1 oder 2 mit der meisten Praxis
sum(bew$note <= 2 & bew$praxis >= 3)   # 3
sum(bew$note <= 2 & bew$praxis >= 2)   # 6
# Mit mindestens 3 Jahren Praxis sind es 3 Personen, mit mindestens 2 Jahren schon 6. Die Praxis allein
# trennt also nicht genau 5 Personen ab. Ein weiteres Kriterium ist nötig, etwa die Note bei 2 Jahren Praxis.
