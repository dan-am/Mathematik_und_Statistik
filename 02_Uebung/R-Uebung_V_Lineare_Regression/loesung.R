# R-Übung V: Lineare Regression
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Regressionsgerade, Prognose, Residuen, Bestimmtheitsmaß
#
# Daten in diesem Ordner (CSV, Trennzeichen Komma, Dezimalpunkt), alle fiktiv:
#   wohnungen.csv      60 Wohnungen, Fläche in Quadratmetern und Kaltmiete in Euro
#   gasverbrauch.csv   12 Wochen, Außentemperatur in °C und Gasverbrauch in kWh
#   laeufe.csv         300 Trainingsläufe, Strecke in km und Dauer in Minuten
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location; in Posit Cloud die CSV-Dateien in denselben Ordner hochladen).
#
# Regression beschreibt, wie y im Mittel mit x zusammenhängt. Eine Ursache belegt sie nicht.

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
modell
coef(modell)                 # Achsenabschnitt 3, Steigung 2.5

# b) Dieselben Koeffizienten mit den Schätzformeln (Faktor 1/n)
x <- wagen$alter
y <- wagen$kosten
s_xy <- mean((x - mean(x)) * (y - mean(y)))   # 20
s2_x <- mean((x - mean(x))^2)                 # 8
b_dach <- s_xy / s2_x
a_dach <- mean(y) - b_dach * mean(x)
c(a_dach, b_dach)                             # 3  2.5
cov(x, y) / var(x)                            # 2.5: Mit n − 1 kürzt sich der Teiler ebenfalls.

# c) Streudiagramm mit Gerade und Schwerpunkt
plot(x, y, pch = 19, col = navy, xlab = "Alter in Jahren",
     ylab = "Reparaturkosten in 100 Euro", main = "Lieferwagen: Regressionsgerade")
abline(modell, col = akzent, lwd = 2)
points(mean(x), mean(y), pch = 4, cex = 2, lwd = 2, col = warn)   # (5; 15,5) liegt auf der Geraden
# Deutung: Die Gerade lautet ŷ = 3 + 2,5x. Ein Jahr mehr Alter geht im Mittel mit 250 Euro mehr
# Reparaturkosten im Jahr einher. Den Achsenabschnitt deuten wir nicht, weil x = 0 (Neuwagen)
# außerhalb der beobachteten Werte liegt.


# ============================================================
# Aufgabe 2: Prognose und Extrapolation
# ============================================================

range(x)                                      # 1 bis 10: Wertebereich der Daten
predict(modell, newdata = data.frame(alter = 5))            # 15.5, also 1.550 Euro
neu <- data.frame(alter = c(2, 5, 8, 20))
cbind(neu, prognose = predict(modell, newdata = neu))       # 8  15.5  23  53
# Deutung: 2, 5 und 8 Jahre liegen im Wertebereich, die Prognosen sind dort vertretbar.
# 20 Jahre liegen weit außerhalb (Extrapolation). Ob der Zusammenhang dort noch linear ist, wissen wir
# nicht; die Prognose von 5.300 Euro ist nicht verlässlich.

plot(x, y, type = "n", xlim = c(0, 20), ylim = c(0, 55),
     xlab = "Alter in Jahren", ylab = "Reparaturkosten in 100 Euro",
     main = "Prognose nur im Wertebereich")
rect(min(x), -5, max(x), 60, col = adjustcolor(akzent, alpha.f = 0.15), border = NA)  # Wertebereich
abline(modell, col = akzent, lwd = 2)
points(x, y, pch = 19, col = navy)
points(neu$alter, predict(modell, newdata = neu), pch = 17, col = warn)         # Prognosen

# ============================================================
# Aufgabe 3: Residuen, Streuungszerlegung und Bestimmtheitsmaß
# ============================================================

y_dach <- fitted(modell)                      # Werte auf der Geraden
e <- residuals(modell)                        # Residuen e_i = y_i − ŷ_i
round(cbind(x, y, y_dach, e), 2)
round(sum(e), 10)                             # 0: Die Residuen summieren sich zu 0.

SQT <- sum((y - mean(y))^2)                   # 540 = n · s²_Y = 10 · 54
SQE <- sum((y_dach - mean(y))^2)              # 500
SQR <- sum(e^2)                               # 40
c(SQT = SQT, SQE = SQE, SQR = SQR, Summe = SQE + SQR)
SQE / SQT                                     # 0.9259
1 - SQR / SQT                                 # 0.9259
summary(modell)$r.squared                     # 0.9259
cor(x, y)^2                                   # 0.9259: R² = r² in der einfachen Regression
# Deutung: Die Gerade beschreibt 92,6 % der Streuung der Reparaturkosten; 7,4 % bleiben als Rest.
# summary(modell) zeigt außerdem Standardfehler und p-Werte; die gehören zur induktiven Statistik.

# Residuenplot
plot(y_dach, e, pch = 19, col = navy, xlab = expression("angepasste Werte " * hat(y)), ylab = "Residuen e",
     main = "Lieferwagen: Residuenplot")
abline(h = 0, lty = 2)
# Deutung: Die Residuen streuen ohne erkennbares Muster um 0 (bei nur zehn Punkten grob zu sehen).
# Ein Bogen oder ein Trichter wäre ein Hinweis, dass die Gerade nicht passt.


# ============================================================
# Aufgabe 4: Zwei weitere Datensätze
# ============================================================

# a) Fläche und Kaltmiete von 60 Wohnungen
w <- read.csv("wohnungen.csv")
str(w)
cor(w$flaeche, w$miete)                       # 0.9166
m_w <- lm(miete ~ flaeche, data = w)
coef(m_w)                                     # 18.87  11.8632
summary(m_w)$r.squared                        # 0.8402
plot(w$flaeche, w$miete, pch = 19, col = navy, xlab = "Fläche in Quadratmetern",
     ylab = "Kaltmiete in Euro", main = "Fläche und Miete (n = 60)")
abline(m_w, col = akzent, lwd = 2)
range(w$flaeche)                              # 36 bis 119
predict(m_w, newdata = data.frame(flaeche = 70))        # 849.30 Euro
plot(fitted(m_w), residuals(m_w), pch = 19, col = navy, xlab = "angepasste Werte",
     ylab = "Residuen", main = "Wohnungen: Residuenplot")
abline(h = 0, lty = 2)
# Deutung: starker positiver linearer Zusammenhang (r = 0,92). Ein Quadratmeter mehr geht im Mittel
# mit 11,86 Euro mehr Miete einher. Die Gerade beschreibt 84 % der Streuung der Mieten.
# Für 70 Quadratmeter (im Wertebereich) liegt die Miete laut Gerade bei rund 849 Euro.

# b) Außentemperatur und Gasverbrauch in 12 Wochen
g <- read.csv("gasverbrauch.csv")
g
cor(g$temperatur, g$verbrauch)                # −0.9832
m_g <- lm(verbrauch ~ temperatur, data = g)
coef(m_g)                                     # 516.00  −27.0397
summary(m_g)$r.squared                        # 0.9667
plot(g$temperatur, g$verbrauch, pch = 19, col = navy, xlab = "Außentemperatur in °C",
     ylab = "Gasverbrauch in kWh", main = "Temperatur und Gasverbrauch (n = 12)")
abline(m_g, col = akzent, lwd = 2)
range(g$temperatur)                           # −3.5 bis 14.5
predict(m_g, newdata = data.frame(temperatur = c(5, 25)))    # 380.8 und −160.0
# Deutung: starker negativer Zusammenhang: Je Grad wärmer ist der Verbrauch im Mittel um 27 kWh niedriger.
# Für 5 °C ist die Prognose von rund 381 kWh vertretbar. 25 °C liegt weit außerhalb der beobachteten
# Temperaturen; ein negativer Verbrauch ist unmöglich. So deutlich zeigt sich Extrapolation selten.


# ============================================================
# Aufgabe 5 (freiwillig): Einheiten wechseln; Anscombe-Quartett
# ============================================================

# a) 300 Trainingsläufe, Strecke in km und Dauer in Minuten
l <- read.csv("laeufe.csv")
str(l)
m_l <- lm(dauer_min ~ strecke_km, data = l)
coef(m_l)                                     # 3.42  5.6683
cor(l$strecke_km, l$dauer_min)                # 0.9397
summary(m_l)$r.squared                        # 0.8831
plot(jitter(l$strecke_km, amount = 0.1), l$dauer_min, pch = 19,
     col = adjustcolor(navy, alpha.f = 0.4), xlab = "Strecke in km",
     ylab = "Dauer in Minuten", main = "Trainingsläufe (n = 300)")
abline(m_l, col = akzent, lwd = 2)
# jitter() schiebt die Punkte leicht auseinander, weil die Strecken nur in halben Kilometern vorkommen.

# b) Dauer in Stunden statt Minuten
l$dauer_h <- l$dauer_min / 60
m_h <- lm(dauer_h ~ strecke_km, data = l)
coef(m_h)                                     # 0.0570  0.0945 = 5.6683 / 60
cor(l$strecke_km, l$dauer_h)                  # 0.9397, unverändert
summary(m_h)$r.squared                        # 0.8831, unverändert
# Deutung: Achsenabschnitt und Steigung hängen von der Einheit ab, r und R² nicht.
# Ein Kilometer mehr geht im Mittel mit 5,7 Minuten (0,09 Stunden) mehr Dauer einher.

# c) Anscombe-Quartett (Datensatz anscombe, in R enthalten)
par(mfrow = c(2, 2))
for (k in 1:4) {
  xk <- anscombe[[paste0("x", k)]]
  yk <- anscombe[[paste0("y", k)]]
  mk <- lm(yk ~ xk)
  plot(xk, yk, pch = 19, col = navy, xlim = c(3, 20), ylim = c(3, 13), xlab = "x", ylab = "y",
       main = paste0("Datensatz ", k, ": R² = ", format(round(summary(mk)$r.squared, 2), decimal.mark = ",")))
  abline(mk, col = akzent, lwd = 2)
  print(round(c(a = coef(mk)[[1]], b = coef(mk)[[2]], r = cor(xk, yk)), 2))
}
par(mfrow = c(1, 1))
# Deutung: Alle vier Datensätze haben fast dieselbe Gerade (ŷ ≈ 3 + 0,5x), dasselbe r (0,82)
# und dasselbe R² (0,67). Nur im ersten passt eine Gerade; im zweiten ist der Zusammenhang
# gekrümmt, im dritten und vierten bestimmt ein einzelner Punkt das Ergebnis.
# Darum immer zuerst das Streudiagramm und danach den Residuenplot ansehen.
