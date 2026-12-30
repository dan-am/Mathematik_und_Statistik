# R-Übung II: Häufigkeitsverteilungen
# Gerüst zum Ausfüllen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Häufigkeitstabelle, Diagramme, Klassen und Histogramm, empirische Verteilungsfunktion
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter).
# - An jeder Stelle mit „# TODO“ ergänzt du Code. Vorgegebene Befehle in Kommentaren
#   aktivierst du, indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung jeweils als Kommentar unter dem Code.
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
# TODO: head(), str() und nrow() anwenden.
# Welche Merkmalsträger, welches Merkmal, welches Skalenniveau?

# b) Häufigkeitstabelle
table(bestellungen$zahlungsart)   # In welcher Reihenfolge stehen die Ausprägungen?
# Eigene Reihenfolge festlegen:
v <- factor(bestellungen$zahlungsart,
            levels = c("Rechnung", "Kreditkarte", "Lastschrift", "Wallet", "anderes"))
# TODO: H <- table(v)
# TODO: h <- prop.table(H)
# TODO: h auf vier Stellen runden

# c) Kontrollen
# TODO: sum(H) und sum(h)
# Deutung:


# ============================================================
# Aufgabe 2: Säulen- und Kreisdiagramm
# ============================================================

# a) Säulendiagramm mit absoluten, dann mit relativen Häufigkeiten
# barplot(H, col = akzent, main = "Zahlungsart (n = 240)",
#         ylab = "absolute Häufigkeit")
# TODO: dasselbe mit h

# b) TODO: Säulen nach Häufigkeit sortieren, Tipp: sort(H, decreasing = TRUE)

# c) Kreisdiagramm: Winkel = h_j · 360°
# TODO: winkel <- ...   (für Rechnung müssen 144 Grad herauskommen)
# pie(H, main = "Zahlungsart (n = 240)")
# Deutung: Wofür eignet sich welches Diagramm besser?


# ============================================================
# Aufgabe 3: Klassen bilden mit cut() und Histogramm
# ============================================================

bestellwerte <- read.csv("bestellwerte.csv")
x <- bestellwerte$wert   # Bestellwert in Euro
n <- length(x)
# TODO: range(x) und sqrt(n) (Faustregel für die Zahl der Klassen)

# a) Sechs gleich breite Klassen [0, 30), [30, 60), …, [150, 180)
grenzen <- seq(0, 180, by = 30)
# TODO: klasse <- cut(x, breaks = grenzen, right = FALSE)
# TODO: Wohin kommen die Werte 30 und 60? Vergleiche
#       cut(c(30, 60), breaks = grenzen, right = FALSE) mit cut(c(30, 60), breaks = grenzen)

# b) Klassentabelle mit H_j, h_j, Breite d_j, Mitte a_j und Dichte h_j / d_j
# TODO: H_k <- table(klasse)
# TODO: h_k <- prop.table(H_k)
d_k <- diff(grenzen)
mitte_k <- (grenzen[-1] + grenzen[-length(grenzen)]) / 2
# TODO: dichte_k <- ...
# TODO: alles in einem data.frame() zusammenstellen

# c) Histogramm mit Häufigkeitsdichte als Höhe
# hist(x, breaks = grenzen, right = FALSE, freq = FALSE, col = akzent,
#      main = "Bestellwerte (n = 36)",
#      xlab = "Bestellwert in Euro", ylab = "Häufigkeitsdichte")
# TODO: Mit hg <- hist(..., plot = FALSE) prüfen: hg$counts und hg$density
# Deutung:


# ============================================================
# Aufgabe 4: Histogramm mit ungleichen Klassenbreiten
# ============================================================

grenzen2 <- c(0, 30, 45, 60, 90, 120, 180)
# TODO: Klassentabelle wie in Aufgabe 3 mit H_j, h_j, d_j und h_j / d_j

# Falsch und richtig nebeneinander (aktivieren, wenn die Tabelle steht):
# par(mfrow = c(1, 2))
# falsch <- hist(x, breaks = grenzen2, right = FALSE, plot = FALSE)
# falsch$density <- falsch$counts / n          # Höhe = h_j statt Dichte
# plot(falsch, freq = FALSE, main = "falsch: Höhe = h_j", xlab = "Bestellwert in Euro")
# hist(x, breaks = grenzen2, right = FALSE, freq = FALSE, col = akzent,
#      main = "richtig: Höhe = h_j / d_j", xlab = "Bestellwert in Euro")
# par(mfrow = c(1, 1))
# Deutung: Welche Klasse wirkt links zu groß, und warum?


# ============================================================
# Aufgabe 5: Kumulierte Häufigkeiten und empirische Verteilungsfunktion
# ============================================================

# a) TODO: F_k <- cumsum(h_k); welcher Anteil der Bestellungen liegt unter 60 Euro?

# b) Empirische Verteilungsfunktion
Fn <- ecdf(x)
Fn(60)
# TODO: Fn(90), Fn(49.9) und 1 - Fn(100); was bedeuten die Zahlen?
# plot(Fn, main = "Empirische Verteilungsfunktion der Bestellwerte",
#      xlab = "Bestellwert in Euro", ylab = "F(x)")
# Deutung:


# ============================================================
# Aufgabe 6 (freiwillig): Bewerbungen, Testnote und Praxiserfahrung
# ============================================================

bew <- read.csv("bewerbungen.csv")
# TODO: a) Häufigkeiten und kumulierte Häufigkeiten der Testnoten, Kreisdiagramm
# TODO: b) Praxiserfahrung getrennt für Note 1 oder 2 und Note 3 bis 5, mit relativen Häufigkeiten
#          Tipp: table(bew$praxis[bew$note <= 2])
# TODO: c) Fünf Gesprächstermine für Note 1 oder 2 mit der meisten Praxis: Geht das auf?
