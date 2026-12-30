# Präsenztag 2, Block 2: Gruppenarbeit, einen Datensatz beschreiben
# Gerüst für die Gruppen A bis D
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Passend zu den R-Übungen II bis V.
#
# Auftrag: Beschreibt euren Datensatz so, dass jemand ohne Statistikkenntnisse versteht, was darin steckt.
# Für die Präsentation in Block 3 braucht ihr:
#   - drei Grafiken (Verteilung, Vergleich der Gruppen, Zusammenhang mit Gerade)
#   - eine kleine Tabelle mit den wichtigsten Kennzahlen
#   - drei Sätze mit eurem Ergebnis und einen Satz, was die Daten nicht zeigen
#
# Gruppe A: Autos (Gewicht und Verbrauch)        Gruppe B: Luftqualität (Temperatur und Ozon)
# Gruppe C: Schwertlilien (Länge und Breite)     Gruppe D: Abteilungen (Beschwerden und Gesamturteil)
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location).

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"

gruppe <- "A"                              # hier euren Buchstaben eintragen
source("daten.R", encoding = "UTF-8")      # legt den Datensatz d und die Beschriftungen info an


# ============================================================
# Schritt 1: Daten kennenlernen
# ============================================================

str(d)
# TODO: head(d), summary(d). Wie viele Merkmalsträger? Welches Skalenniveau haben x, y und gruppe?
# TODO: Fehlen Werte? colSums(is.na(d))
# Bei fehlenden Werten: mean(d$y, na.rm = TRUE), quantile(..., na.rm = TRUE), cor(..., use = "complete.obs")


# ============================================================
# Schritt 2: Verteilung von y, Lage und Streuung
# ============================================================

hist(d$y, right = FALSE, col = akzent, border = "white", xlab = info$y, ylab = "Häufigkeit", main = info$titel)
# TODO: Mittel, Median, Quartile (type = 2), Quartilsabstand, Standardabweichung mit 1/n
# TODO: Variationskoeffizient für y. Dürft ihr ihn auch für x berechnen?
# Ist die Verteilung symmetrisch oder schief? Gibt es Ausreißer?


# ============================================================
# Schritt 3: Vergleich der Gruppen
# ============================================================

# TODO: boxplot(y ~ gruppe, data = d, col = akzent, xlab = info$gruppe, ylab = info$y)
# TODO: Median je Gruppe: tapply(d$y, d$gruppe, median, na.rm = TRUE)


# ============================================================
# Schritt 4: Zusammenhang von x und y
# ============================================================

# TODO: Streudiagramm; Punkte nach Gruppe einfärben: col = as.integer(factor(d$gruppe))
# TODO: Korrelation nach Bravais-Pearson und nach Spearman. Was sagt der Unterschied?
# TODO: Korrelation je Gruppe: sapply(split(d, d$gruppe), function(t) cor(t$x, t$y, use = "complete.obs"))


# ============================================================
# Schritt 5: Regressionsgerade
# ============================================================

# TODO: modell <- lm(y ~ x, data = d) ; coef(modell) ; summary(modell)$r.squared
# TODO: Gerade ins Streudiagramm, dazu der Residuenplot
info$prognose                              # zwei Werte von x für eine Prognose
# TODO: predict(modell, newdata = data.frame(x = info$prognose)). Welche Prognose ist vertretbar?


# ============================================================
# Schritt 6: Ergebnis in drei Sätzen
# ============================================================

# 1.
# 2.
# 3.
# Das zeigen die Daten nicht:
