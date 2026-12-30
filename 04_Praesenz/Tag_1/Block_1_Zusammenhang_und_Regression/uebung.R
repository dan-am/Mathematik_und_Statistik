# Präsenztag 1, Block 1: Zusammenhang und lineare Regression an einem Datensatz
# Gerüst für die Arbeit in Gruppen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Kontingenztafel, Korrelation, lineare Regression
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter).
# - An jeder Stelle mit „# TODO“ ergänzt du Code; auskommentierte Befehle aktivierst du,
#   indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung als Kommentar. Zusammenhangsmaße belegen keine Ursache.
#
# Daten in diesem Ordner: onlineshop.csv, 120 Kundinnen und Kunden eines Online-Shops in einem Monat, fiktiv
#   kunde          laufende Nummer
#   kanal          Newsletter, Suche oder Social Media
#   geraet         Laptop oder Smartphone
#   minuten        Zeit im Shop in Minuten
#   umsatz         Umsatz in Euro
#   zufriedenheit  1 (sehr unzufrieden) bis 5 (sehr zufrieden)
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location).

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"


# ============================================================
# Aufgabe 1: Daten kennenlernen
# ============================================================

# a) Einlesen und ansehen
shop <- read.csv("onlineshop.csv", fileEncoding = "UTF-8")
# TODO: str(), head(). Welches Skalenniveau hat jedes Merkmal?

# b) Umsatz: Mittel, Median, Quartile (type = 2), Standardabweichung mit 1/n
# TODO:
# Was sagt der Vergleich von Mittel und Median?

# c) Ausreißer im Boxplot
# boxplot(shop$umsatz, horizontal = TRUE, col = akzent, xlab = "Umsatz in Euro")
# TODO: obere Grenze = oberes Quartil + 1,5 · Quartilsabstand; welche Personen liegen darüber?
# Welche Person fällt besonders auf, und was könnte dahinterstecken?

ohne <- shop[shop$kunde != 120, ]     # Datensatz ohne die auffällige Person
# TODO: Mittel und Median noch einmal mit ohne$umsatz


# ============================================================
# Aufgabe 2: Kanal und Gerät (zwei nominale Merkmale)
# ============================================================

# a) Kontingenztafel mit Rändern
tafel <- table(Kanal = shop$kanal, Geraet = shop$geraet)
# TODO: addmargins(tafel)

# b) Bedingte Verteilung des Geräts je Kanal
# TODO: prop.table(tafel, margin = ...)

# c) Erwartete Häufigkeiten, Chi-Quadrat und C*
n <- sum(tafel)
# TODO: erwartet <- outer(rowSums(tafel), colSums(tafel)) / n
# TODO: chi2 <- ...
# TODO: C* mit M <- min(dim(tafel))
# Deutung:


# ============================================================
# Aufgabe 3: Zeit im Shop und Umsatz (zwei metrische Merkmale)
# ============================================================

# a) Streudiagramm
plot(shop$minuten, shop$umsatz, pch = 19, col = navy, xlab = "Zeit im Shop in Minuten",
     ylab = "Umsatz in Euro")

# b) Kovarianz mit 1/n und Korrelation, einmal mit shop und einmal mit ohne
cov_n <- function(x, y) mean((x - mean(x)) * (y - mean(y)))
# TODO:

# c) Rangkorrelation nach Spearman: cor(..., method = "spearman")
# TODO:
# Warum ändert sich r stark und die Rangkorrelation kaum?


# ============================================================
# Aufgabe 4: Zufriedenheit und Umsatz (ordinal und metrisch)
# ============================================================

# boxplot(umsatz ~ zufriedenheit, data = ohne, col = akzent)
# TODO: passendes Zusammenhangsmaß berechnen. Warum nicht die Korrelation nach Bravais-Pearson?


# ============================================================
# Aufgabe 5: Regressionsgerade ohne die auffällige Person
# ============================================================

# a) Schätzformeln und lm()
x <- ohne$minuten
y <- ohne$umsatz
# TODO: b_dach <- cov_n(x, y) / mean((x - mean(x))^2) ; a_dach <- ...
# TODO: modell <- lm(umsatz ~ minuten, data = ohne) ; coef(modell) ; summary(modell)$r.squared

# b) Gerade ins Streudiagramm: abline(modell, col = akzent, lwd = 2)
# TODO:

# c) Prognose für 60 und für 300 Minuten: predict(modell, newdata = data.frame(minuten = c(60, 300)))
# TODO: Welche Prognose ist vertretbar? Prüfe range(x).

# d) Residuenplot: plot(fitted(modell), residuals(modell)) ; abline(h = 0, lty = 2)
# TODO:


# ============================================================
# Aufgabe 6 (freiwillig): Geben Personen am Laptop mehr aus?
# ============================================================

# TODO: mittlere Zeit und mittlerer Umsatz je Gerät: aggregate(cbind(minuten, umsatz) ~ geraet, data = ohne, FUN = mean)
# TODO: je Gerät eine Regressionsgerade: lm(umsatz ~ minuten, data = ohne, subset = geraet == "Laptop")
# Was unterscheidet die Geräte wirklich?
