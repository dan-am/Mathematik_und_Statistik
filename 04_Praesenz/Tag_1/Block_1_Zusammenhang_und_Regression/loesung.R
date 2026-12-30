# Präsenztag 1, Block 1: Zusammenhang und lineare Regression an einem Datensatz
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Kontingenztafel, Korrelation, lineare Regression
#
# Kursdefinitionen in R:
# - Quantile: quantile(x, p, type = 2)
# - Varianz und Kovarianz mit 1/n; var(), sd() und cov() teilen durch n − 1
# - Chi-Quadrat ohne Yates-Korrektur, C* normiert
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
str(shop)
head(shop)
# Skalenniveaus: kanal und geraet nominal, zufriedenheit ordinal, minuten und umsatz metrisch.
# kunde ist nur eine Nummer; ein Mittelwert davon hat keine Bedeutung.

# b) Umsatz: Lage und Streuung
mean(shop$umsatz)                                    # 57.75
median(shop$umsatz)                                  # 52.46
q <- quantile(shop$umsatz, c(0.25, 0.75), type = 2)
q                                                    # 36.095  69.790
sqrt(mean((shop$umsatz - mean(shop$umsatz))^2))      # 41.58, Standardabweichung mit 1/n
# Das Mittel liegt über dem Median: ein Hinweis auf hohe Werte am oberen Rand.

# c) Ausreißer im Boxplot
boxplot(shop$umsatz, horizontal = TRUE, col = akzent, xlab = "Umsatz in Euro", main = "Umsatz je Person")
grenze <- q[[2]] + 1.5 * (q[[2]] - q[[1]])
grenze                                               # 120.33
shop[shop$umsatz > grenze, ]                         # vier Personen, darunter Nr. 120 mit 390 Euro
# Deutung: Drei Werte liegen knapp über der Grenze und gehören zu langen Besuchen. Nr. 120 fällt heraus:
# 390 Euro in 22 Minuten, vermutlich eine Großbestellung. Löschen dürfen wir sie nicht einfach;
# wir rechnen mit und ohne sie und sagen das dazu.
ohne <- shop[shop$kunde != 120, ]
nrow(ohne)                                           # 119
c(mean(ohne$umsatz), median(ohne$umsatz))            # 54.96  52.38: Das Mittel sinkt, der Median kaum.


# ============================================================
# Aufgabe 2: Kanal und Gerät (zwei nominale Merkmale)
# ============================================================

# a) Kontingenztafel mit Rändern
tafel <- table(Kanal = shop$kanal, Geraet = shop$geraet)
addmargins(tafel)                                    # Newsletter 26 14, Social Media 11 23, Suche 23 23

# b) Bedingte Verteilung des Geräts je Kanal
bedingt <- prop.table(tafel, margin = 1)
round(bedingt, 2)                                    # Smartphone: 0.35, 0.68, 0.50
barplot(t(bedingt), col = c(akzent, navy), ylab = "Anteil", xlim = c(0, 5),
        legend.text = colnames(bedingt), args.legend = list(x = "right", bty = "n"),
        main = "Gerät je Kanal")

# c) Erwartete Häufigkeiten, Chi-Quadrat und C*
n <- sum(tafel)
erwartet <- outer(rowSums(tafel), colSums(tafel)) / n
erwartet                                             # 20 20 / 17 17 / 23 23
chi2 <- sum((tafel - erwartet)^2 / erwartet)
chi2                                                 # 7.835
M <- min(dim(tafel))
sqrt(chi2 / (n + chi2)) * sqrt(M / (M - 1))          # 0.3501, C*
# Deutung: mittlerer Zusammenhang. Wer über Social Media kommt, nutzt meist das Smartphone (68 %),
# wer über den Newsletter kommt, meist den Laptop (65 %). Eine Ursache belegt das nicht.


# ============================================================
# Aufgabe 3: Zeit im Shop und Umsatz (zwei metrische Merkmale)
# ============================================================

# a) Streudiagramm, Großbestellung hervorgehoben
plot(shop$minuten, shop$umsatz, pch = 19, col = navy, xlab = "Zeit im Shop in Minuten",
     ylab = "Umsatz in Euro", main = "Zeit im Shop und Umsatz (n = 120)")
points(22, 390, pch = 19, col = warn, cex = 1.4)

# b) Kovarianz mit 1/n und Korrelation, mit und ohne Nr. 120
cov_n <- function(x, y) mean((x - mean(x)) * (y - mean(y)))
c(mit = cov_n(shop$minuten, shop$umsatz), ohne = cov_n(ohne$minuten, ohne$umsatz))   # 459.1  539.3
c(mit = cor(shop$minuten, shop$umsatz), ohne = cor(ohne$minuten, ohne$umsatz))       # 0.457  0.787

# c) Rangkorrelation nach Spearman
c(mit  = cor(shop$minuten, shop$umsatz, method = "spearman"),
  ohne = cor(ohne$minuten, ohne$umsatz, method = "spearman"))                        # 0.697  0.731
# Deutung: Eine einzige Bestellung drückt r von 0,79 auf 0,46. Spearman rechnet mit Rängen und
# reagiert viel schwächer. Ohne die Großbestellung besteht ein starker positiver linearer Zusammenhang.


# ============================================================
# Aufgabe 4: Zufriedenheit und Umsatz (ordinal und metrisch)
# ============================================================

table(ohne$zufriedenheit)                            # 8 18 36 35 22
boxplot(umsatz ~ zufriedenheit, data = ohne, col = akzent, xlab = "Zufriedenheit (1 bis 5)",
        ylab = "Umsatz in Euro", main = "Umsatz je Zufriedenheit")
round(tapply(ohne$umsatz, ohne$zufriedenheit, median), 2)       # 16.24 29.52 47.97 55.05 92.60
cor(ohne$zufriedenheit, ohne$umsatz, method = "spearman")       # 0.7235
# Deutung: starker positiver Zusammenhang: Wer zufriedener ist, hat tendenziell mehr Umsatz.
# Zufriedenheit ist ordinal, die Abstände zwischen den Stufen sind nicht festgelegt. Darum Spearman.
# Ob Zufriedenheit den Umsatz erhöht oder ein gelungener Einkauf zufrieden macht, bleibt offen.


# ============================================================
# Aufgabe 5: Regressionsgerade ohne die Großbestellung
# ============================================================

# a) Schätzformeln und lm()
x <- ohne$minuten
y <- ohne$umsatz
b_dach <- cov_n(x, y) / mean((x - mean(x))^2)
a_dach <- mean(y) - b_dach * mean(x)
c(a = a_dach, b = b_dach)                            # 9.219  0.927
modell <- lm(umsatz ~ minuten, data = ohne)
coef(modell)                                         # dieselben Zahlen
summary(modell)$r.squared                            # 0.6187, gleich cor(x, y)^2

# b) Grafik mit beiden Geraden
plot(shop$minuten, shop$umsatz, pch = 19, col = navy, xlab = "Zeit im Shop in Minuten",
     ylab = "Umsatz in Euro", main = "Regressionsgerade mit und ohne Großbestellung")
abline(modell, col = akzent, lwd = 2)
abline(lm(umsatz ~ minuten, data = shop), col = warn, lwd = 2, lty = 2)
legend("topright", lwd = 2, lty = c(1, 2), col = c(akzent, warn), legend = c("ohne Nr. 120", "mit Nr. 120"), bty = "n")
summary(lm(umsatz ~ minuten, data = shop))$r.squared            # 0.2091
# Deutung: Die Großbestellung verschiebt die Gerade wenig, R² fällt aber von 0,62 auf 0,21.

# c) Prognose
range(x)                                             # 8 bis 120 Minuten
predict(modell, newdata = data.frame(minuten = c(60, 300)))     # 64.85  287.38
# Deutung: ŷ = 9,22 + 0,93x. Eine Minute mehr im Shop geht im Mittel mit 93 Cent mehr Umsatz einher.
# Die Gerade beschreibt 62 % der Streuung. 60 Minuten liegen im Wertebereich, die Prognose von rund
# 65 Euro ist vertretbar. 300 Minuten sind Extrapolation, die 287 Euro sind nicht verlässlich.

# d) Residuenplot
plot(fitted(modell), residuals(modell), pch = 19, col = navy, xlab = "angepasste Werte", ylab = "Residuen",
     main = "Residuenplot (ohne Nr. 120)")
abline(h = 0, lty = 2)
# Deutung: Die Residuen streuen ohne klares Muster um 0. Die Gerade passt als Beschreibung.
# Ein Punkt liegt weit unten (Residuum rund −60): 106 Minuten im Shop, aber nur gut 47 Euro Umsatz.


# ============================================================
# Aufgabe 6 (freiwillig): Geben Personen am Laptop mehr aus?
# ============================================================

aggregate(cbind(minuten, umsatz) ~ geraet, data = ohne, FUN = mean)   # Laptop 57.7 und 61.18, Smartphone 41.1 und 48.84
laptop <- lm(umsatz ~ minuten, data = ohne, subset = geraet == "Laptop")
handy <- lm(umsatz ~ minuten, data = ohne, subset = geraet == "Smartphone")
round(rbind(Laptop = coef(laptop), Smartphone = coef(handy)), 2)      # 6.29 0.95 / 9.68 0.95
plot(ohne$minuten, ohne$umsatz, pch = 19, col = ifelse(ohne$geraet == "Laptop", navy, akzent),
     xlab = "Zeit im Shop in Minuten", ylab = "Umsatz in Euro", main = "Umsatz nach Gerät")
abline(laptop, col = navy, lwd = 2)
abline(handy, col = akzent, lwd = 2)
legend("topleft", pch = 19, col = c(navy, akzent), legend = c("Laptop", "Smartphone"), bty = "n")
# Deutung: Am Laptop ist der Umsatz im Mittel gut 12 Euro höher. Die beiden Geraden sind aber fast gleich:
# Bei gleicher Zeit im Shop unterscheiden sich die Geräte kaum. Am Laptop bleiben die Personen länger,
# und das geht mit mehr Umsatz einher. Ein drittes Merkmal kann einen Unterschied also erklären.
