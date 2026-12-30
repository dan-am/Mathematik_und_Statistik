# R-Übung V: Lineare Regression
# Gerüst zum Ausfüllen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Regressionsgerade, Prognose, Residuen, Bestimmtheitsmaß
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter).
# - An jeder Stelle mit „# TODO“ ergänzt du Code; auskommentierte Befehle aktivierst du,
#   indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung als Kommentar. Regression beschreibt, wie y im Mittel mit x
#   zusammenhängt; eine Ursache belegt sie nicht.
#
# Daten in diesem Ordner (CSV, Trennzeichen Komma, Dezimalpunkt), alle fiktiv:
#   wohnungen.csv      60 Wohnungen, Fläche in Quadratmetern und Kaltmiete in Euro
#   gasverbrauch.csv   12 Wochen, Außentemperatur in °C und Gasverbrauch in kWh
#   laeufe.csv         300 Trainingsläufe, Strecke in km und Dauer in Minuten
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location; in Posit Cloud die CSV-Dateien in denselben Ordner hochladen).

navy <- "#173B64"
akzent <- "#3792A6"
warn <- "#B03A2E"


# ============================================================
# Aufgabe 1: Regressionsgerade mit lm()
# ============================================================

# Zehn Lieferwagen: Alter in Jahren, Reparaturkosten im Jahr in 100 Euro (fiktiv)
wagen <- data.frame(alter  = c(1, 2, 3, 3, 4, 5, 6, 7, 9, 10),
                    kosten = c(2.5, 8, 13.5, 8.5, 15, 14.5, 20, 22.5, 24.5, 26))

# a) Gerade mit lm(): erst y, dann ~, dann x
modell <- lm(kosten ~ alter, data = wagen)
# TODO: coef(modell)

# b) Dieselben Koeffizienten mit den Schätzformeln (Faktor 1/n)
x <- wagen$alter
y <- wagen$kosten
# TODO: s_xy <- mean((x - mean(x)) * (y - mean(y)))
# TODO: s2_x <- ...
# TODO: b_dach <- s_xy / s2_x ; a_dach <- mean(y) - b_dach * mean(x)
# TODO: Vergleich mit cov(x, y) / var(x)

# c) Streudiagramm mit Gerade und Schwerpunkt
# plot(x, y, pch = 19, col = navy, xlab = "Alter in Jahren",
#      ylab = "Reparaturkosten in 100 Euro")
# abline(modell, col = akzent, lwd = 2)
# TODO: Schwerpunkt (Mittelwert von x, Mittelwert von y) mit points(..., pch = 4) einzeichnen
# Deutung der Steigung in Euro:


# ============================================================
# Aufgabe 2: Prognose und Extrapolation
# ============================================================

# TODO: range(x)
# TODO: predict(modell, newdata = data.frame(alter = 5))
neu <- data.frame(alter = c(2, 5, 8, 20))
# TODO: Prognosen für alle Werte in neu; welche sind verlässlich?
# Deutung:


# ============================================================
# Aufgabe 3: Residuen, Streuungszerlegung und Bestimmtheitsmaß
# ============================================================

y_dach <- fitted(modell)
e <- residuals(modell)
# TODO: cbind(x, y, y_dach, e) und sum(e)
# TODO: SQT <- sum((y - mean(y))^2)
# TODO: SQE <- ...
# TODO: SQR <- ...
# TODO: Prüfe SQT = SQE + SQR
# TODO: R² als SQE / SQT, mit summary(modell)$r.squared und mit cor(x, y)^2
# Residuenplot:
# plot(y_dach, e, pch = 19, xlab = "angepasste Werte", ylab = "Residuen")
# abline(h = 0, lty = 2)
# Deutung:


# ============================================================
# Aufgabe 4: Zwei weitere Datensätze
# ============================================================

# a) Fläche und Kaltmiete von 60 Wohnungen
w <- read.csv("wohnungen.csv")
str(w)
# TODO: Streudiagramm, cor(), lm(miete ~ flaeche, data = w), coef(), R²
# TODO: Residuenplot; Prognose für 70 Quadratmeter (im Wertebereich?)
# Deutung der Steigung:

# b) Außentemperatur und Gasverbrauch in 12 Wochen
g <- read.csv("gasverbrauch.csv")
g
# TODO: Streudiagramm, cor(), lm(verbrauch ~ temperatur, data = g), coef(), R²
# TODO: Prognosen für 5 °C und für 25 °C; welche ist vertretbar?
# Deutung, ohne Kausalaussage:


# ============================================================
# Aufgabe 5 (freiwillig): Einheiten wechseln; Anscombe-Quartett
# ============================================================

l <- read.csv("laeufe.csv")
# TODO: a) lm(dauer_min ~ strecke_km, data = l), r und R²
#          Tipp für das Streudiagramm: jitter(l$strecke_km, amount = 0.1)
# TODO: b) Dauer in Stunden (geteilt durch 60): Was ändert sich an a, b, r und R²?
# TODO: c) Datensatz anscombe (in R enthalten): für k = 1 bis 4 die Gerade yk ~ xk, r und R²
#          berechnen und die vier Streudiagramme mit par(mfrow = c(2, 2)) zeichnen.
