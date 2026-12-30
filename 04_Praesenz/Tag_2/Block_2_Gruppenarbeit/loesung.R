# Präsenztag 2, Block 2: Gruppenarbeit, einen Datensatz beschreiben
# Musterlösung für die Gruppen A bis D
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen in den Kommentaren zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Alle Kennzahlen nach den Kursdefinitionen: Quantile type = 2, Standardabweichung mit 1/n.
# Arbeitsverzeichnis: der Ordner dieser Datei.

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"

kennzahlen <- function(x) {
  x <- x[!is.na(x)]
  q <- quantile(x, c(0.25, 0.5, 0.75), type = 2)
  s <- sqrt(mean((x - mean(x))^2))
  c(n = length(x), mittel = mean(x), Q1 = q[[1]], median = q[[2]], Q3 = q[[3]], IQR = q[[3]] - q[[1]], s = s, v = s / mean(x))
}

# Alle Schritte aus gruppenarbeit.R für einen Datensatz
auswerten <- function(d, info) {
  farben <- c(navy, akzent, warn, "goldenrod3", "grey40")
  g <- factor(d$gruppe)
  hist(d$y, right = FALSE, col = akzent, border = "white", xlab = info$y, ylab = "Häufigkeit", main = info$titel)
  boxplot(d$y ~ g, col = akzent, xlab = info$gruppe, ylab = info$y, main = info$titel)
  modell <- lm(y ~ x, data = d)
  plot(d$x, d$y, pch = 19, col = farben[g], xlab = info$x, ylab = info$y, main = info$titel)
  abline(modell, lwd = 2)
  legend("topleft", pch = 19, col = farben[seq_along(levels(g))], legend = levels(g), bty = "n", cex = 0.8)
  plot(fitted(modell), residuals(modell), pch = 19, col = navy, xlab = "angepasste Werte", ylab = "Residuen", main = "Residuenplot")
  abline(h = 0, lty = 2)

  cat("\nfehlende Werte in y:", sum(is.na(d$y)), "\n")
  print(round(rbind(x = kennzahlen(d$x), y = kennzahlen(d$y)), 3))
  cat("Median von y je Gruppe\n")
  print(tapply(d$y, d$gruppe, median, na.rm = TRUE))
  cat("Zusammenhang\n")
  print(round(c(r = cor(d$x, d$y, use = "complete.obs"), spearman = cor(d$x, d$y, use = "complete.obs", method = "spearman")), 3))
  cat("r je Gruppe\n")
  print(round(sapply(split(d, d$gruppe), function(t) cor(t$x, t$y, use = "complete.obs")), 3))
  cat("Gerade und R²\n")
  print(round(c(a = coef(modell)[[1]], b = coef(modell)[[2]], R2 = summary(modell)$r.squared), 4))
  cat("Wertebereich von x:", range(d$x[!is.na(d$y)]), "\n")
  print(round(cbind(x = info$prognose, prognose = predict(modell, newdata = data.frame(x = info$prognose))), 1))
}


# ============================================================
# Gruppe A: Autos
# ============================================================

gruppe <- "A"
source("daten.R", encoding = "UTF-8")
auswerten(d, info)
# Lage und Streuung: Verbrauch im Mittel 12,75 und im Median 12,3 Liter je 100 km, s = 3,8, v = 0,30.
# Die Verteilung ist leicht rechtsschief; zwei schwere Autos verbrauchen über 20 Liter.
# Gruppen: Autos mit Automatik verbrauchen im Median 13,6 Liter, mit Schaltung 10,3 Liter.
# Zusammenhang: r = 0,89, stark positiv. Gerade: 100 kg mehr Gewicht gehen im Mittel mit rund
# 0,8 Liter mehr Verbrauch einher; R² = 0,79.
# Prognose: 1.500 kg liegt im Wertebereich (686 bis 2.460 kg), rund 13 Liter sind vertretbar.
# 4.000 kg ist Extrapolation.
# Das zeigen die Daten nicht: ob das Getriebe den Verbrauch senkt. Autos mit Automatik sind hier auch
# deutlich schwerer (im Mittel 1.709 gegenüber 1.094 kg). Und die Modelle stammen von 1973/74.
round(tapply(d$x, d$gruppe, mean))         # 1709  1094


# ============================================================
# Gruppe B: Luftqualität
# ============================================================

gruppe <- "B"
source("daten.R", encoding = "UTF-8")
auswerten(d, info)
# Fehlende Werte: Ozon fehlt an 37 von 153 Tagen. mean(d$y) liefert NA; mit na.rm = TRUE rechnet R mit 116 Tagen.
# Ob die 37 Tage besonders waren, wissen wir nicht. Das gehört in die Präsentation.
# Lage und Streuung: Ozon im Mittel 42,1 und im Median 31,5 ppb, s = 32,8. Mittel deutlich über Median: rechtsschief.
# Der Variationskoeffizient ist für Ozon erlaubt (0,78), für die Temperatur in °C nicht: Sie hat keinen
# natürlichen Nullpunkt.
# Gruppen: Im Juli (Median 60) und August (52) ist die Ozonbelastung am höchsten.
# Zusammenhang: r = 0,70 und r_SP = 0,77. Spearman ist größer: Der Zusammenhang ist monoton, aber gekrümmt.
# Gerade: je Grad im Mittel 4,4 ppb mehr; R² = 0,49. Der Residuenplot zeigt einen deutlichen Bogen:
# Bei niedrigen und hohen Temperaturen liegt das Ozon über der Geraden, dazwischen meist darunter.
# Prognose: 30 °C liegt im Wertebereich (13,9 bis 36,1 °C), rund 62 ppb. 5 °C ist Extrapolation und ergibt
# eine negative Ozonbelastung; das kann nicht sein.
# Das zeigen die Daten nicht: ob Wärme allein das Ozon erhöht. Sonne und Wind spielen vermutlich mit.


# ============================================================
# Gruppe C: Schwertlilien
# ============================================================

gruppe <- "C"
source("daten.R", encoding = "UTF-8")
auswerten(d, info)
# Lage und Streuung: Breite im Mittel 3,06 und im Median 3,0 cm, s = 0,43, v = 0,14. Annähernd symmetrisch.
# Gruppen: setosa hat die breitesten Kelchblätter (Median 3,4 cm), versicolor die schmalsten (2,8 cm).
# Zusammenhang insgesamt: r = −0,12, fast kein linearer Zusammenhang; R² = 0,01.
# Zusammenhang je Art: 0,74 (setosa), 0,53 (versicolor), 0,46 (virginica), also in jeder Art positiv!
# Deutung: Die Arten liegen an verschiedenen Stellen des Diagramms. Wirft man sie zusammen, verschwindet der
# Zusammenhang und dreht sogar das Vorzeichen (Simpson-Paradoxon). Eine Gerade für alle ist hier irreführend.
# Prognose: Auch bei 6 cm (im Wertebereich 4,3 bis 7,9 cm) hilft die gemeinsame Gerade nicht weiter; 12 cm ist
# zusätzlich Extrapolation.
# Besser: eine Gerade je Art.
round(sapply(split(d, d$gruppe), function(t) coef(lm(y ~ x, data = t))), 3)   # Steigungen 0.799 0.320 0.232


# ============================================================
# Gruppe D: Abteilungen
# ============================================================

gruppe <- "D"
source("daten.R", encoding = "UTF-8")
auswerten(d, info)
# Merkmalsträger sind die 30 Abteilungen, nicht die befragten Personen. Die Werte sind Prozentanteile.
# Lage und Streuung: Gesamturteil im Mittel 64,6 und im Median 65,5 %, s = 12,0, v = 0,19. Annähernd symmetrisch.
# Gruppen: Abteilungen mit vielen Lernmöglichkeiten haben ein besseres Gesamturteil (Median 72 gegenüber 61 %).
# Eine Abteilung fällt heraus: Lernmöglichkeiten knapp über dem Median, aber nur 40 % beim Gesamturteil.
# Zusammenhang: r = 0,83, stark positiv. Gerade: Zehn Prozentpunkte mehr Zufriedenheit mit dem Umgang mit
# Beschwerden gehen im Mittel mit 7,5 Prozentpunkten mehr beim Gesamturteil einher; R² = 0,68.
# Prognose: 60 % liegt im Wertebereich (37 bis 90 %), rund 60 % Gesamturteil. 10 % ist Extrapolation.
# Das zeigen die Daten nicht: ob ein besserer Umgang mit Beschwerden das Gesamturteil hebt. Eine gute
# Führung könnte beides verbessern.
