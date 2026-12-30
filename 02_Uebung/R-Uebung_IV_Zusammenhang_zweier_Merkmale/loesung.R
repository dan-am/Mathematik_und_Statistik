# R-Übung IV: Zusammenhang zweier Merkmale
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Kontingenztafel, Chi-Quadrat und C*, Korrelation, Rangkorrelation
#
# Definitionen in dieser Übung:
# - Chi-Quadrat ohne Yates-Korrektur: chisq.test(tafel, correct = FALSE)
# - Kovarianz deskriptiv mit 1/n: mean((x - mean(x)) * (y - mean(y))); cov() teilt durch n − 1
# - Korrelation und Rangkorrelation: cor(x, y) und cor(x, y, method = "spearman")
# - Zusammenhangsmaße beschreiben Häufigkeiten, keine Ursachen.
#
# Daten: newsletter.csv (200 Personen, Newsletter und Kauf im letzten Monat, fiktiv), sonst im Skript.
# Arbeitsverzeichnis: der Ordner dieser Datei (RStudio: Session > Set Working Directory >
# To Source File Location; in Posit Cloud die CSV-Datei in denselben Ordner hochladen).

navy <- "#173B64"
akzent <- "#3792A6"


# ============================================================
# Aufgabe 1: Kontingenztafel und bedingte Verteilungen
# ============================================================

# a) Urliste einlesen und Kontingenztafel bilden
kunden <- read.csv("newsletter.csv", fileEncoding = "UTF-8")
head(kunden)
tafel <- table(Newsletter = kunden$newsletter, Kauf = kunden$kauf)
tafel                    # H_jk: 45 35 / 40 80
addmargins(tafel)        # mit Randhäufigkeiten H_j. und H_.k und n = 200
n <- sum(tafel)

# b) Relative Häufigkeiten h_jk = H_jk / n
addmargins(prop.table(tafel))   # 0.225 0.175 / 0.200 0.400; Ränder 0.4 0.6 und 0.425 0.575

# c) Bedingte Verteilungen
prop.table(tafel, margin = 1)   # je Zeile: Kaufanteil mit Newsletter 0.5625, ohne 0.3333
prop.table(tafel, margin = 2)   # je Spalte: unter den Kaufenden haben 52,9 % den Newsletter
# margin = 1 teilt durch die Zeilensummen, margin = 2 durch die Spaltensummen.

# Grafik: bedingte Verteilung des Kaufs je Gruppe und für alle
anteile <- rbind(prop.table(tafel, margin = 1), alle = prop.table(colSums(tafel)))
rownames(anteile) <- c("mit Newsletter", "ohne Newsletter", "alle")
anteile
barplot(t(anteile), col = c(akzent, navy), ylab = "Anteil",
        legend.text = c("Kauf", "kein Kauf"), args.legend = list(x = "right", bty = "n", cex = 0.8),
        main = "Kauf nach Newsletter", xlim = c(0, 5))

# d) Empirische Unabhängigkeit? Feld (Newsletter ja, Kauf ja)
h <- prop.table(tafel)
h[1, 1]                                    # 0.225 beobachtet
sum(h[1, ]) * sum(h[, 1])                  # 0.17 bei Unabhängigkeit
# Deutung: 0,225 ≠ 0,17, die Merkmale sind also nicht empirisch unabhängig. Wer den Newsletter hat, kauft
# häufiger (56 %) als die anderen (33 %). Ob der Newsletter den Kauf auslöst oder ob Kaufende ihn eher
# abonnieren, sagt die Tafel nicht.

# ============================================================
# Aufgabe 2: Erwartete Häufigkeiten, Chi-Quadrat und C*
# ============================================================

# a) Erwartete Häufigkeiten bei Unabhängigkeit: H^e_jk = H_j. · H_.k / n
erwartet <- outer(rowSums(tafel), colSums(tafel)) / n
erwartet                                   # 34 46 / 51 69

# b) Chi-Quadrat von Hand und mit chisq.test() ohne Yates-Korrektur
chi2 <- sum((tafel - erwartet)^2 / erwartet)
chi2                                       # 10.3154
test <- chisq.test(tafel, correct = FALSE)
test$statistic                             # 10.3154, dieselbe Zahl
test$expected                              # dieselben erwarteten Häufigkeiten
chisq.test(tafel)$statistic                # 9.3990: mit Yates-Korrektur (Voreinstellung bei 2 × 2)
# Die Yates-Korrektur verkleinert jeden Abstand |H_jk − H^e_jk| um 0,5. Sie gehört zum Test
# in der induktiven Statistik; die beschreibende Kennzahl Chi-Quadrat kennt sie nicht.

# c) Normierter Kontingenzkoeffizient C*
M <- min(dim(tafel))                       # M = min(J, K) = 2
C_stern <- sqrt(chi2 / (n + chi2)) * sqrt(M / (M - 1))
C_stern                                    # 0.3132
# Als Funktion für beliebige Tafeln:
c_stern <- function(tafel) {
  tafel <- as.matrix(tafel)
  n <- sum(tafel)
  erwartet <- outer(rowSums(tafel), colSums(tafel)) / n
  chi2 <- sum((tafel - erwartet)^2 / erwartet)
  M <- min(dim(tafel))
  sqrt(chi2 / (n + chi2)) * sqrt(M / (M - 1))
}
c_stern(tafel)                             # 0.3132
# Deutung: mittlerer Zusammenhang zwischen Newsletter und Kauf (Faustregel: unter 0,3 schwach,
# 0,3 bis 0,6 mittel, darüber stark).

# Doppelt so viele Befragte in denselben Anteilen:
chisq.test(2 * tafel, correct = FALSE)$statistic   # 20.6309: Chi-Quadrat verdoppelt sich
c_stern(2 * tafel)                                 # 0.3132: C* bleibt gleich
# Deutung: Chi-Quadrat wächst mit n, darum taugt es allein nicht als Maß für die Stärke.

# d) Altersgruppe und bevorzugter Kanal, n = 240 (fiktiv)
kanal <- matrix(c(48, 10,  2,
                  30, 28, 12,
                  10, 30, 25,
                   2, 13, 30), nrow = 4, byrow = TRUE,
                dimnames = list(Alter = c("18 bis 29", "30 bis 44", "45 bis 59", "ab 60"),
                                Kanal = c("Social Media", "Suche", "Newsletter")))
addmargins(kanal)
test_k <- chisq.test(kanal, correct = FALSE)
round(test_k$expected, 2)                  # 22.50 20.25 17.25 / 26.25 23.62 20.12 / …
test_k$statistic                           # 101.70
c_stern(kanal)                             # 0.6682
round((kanal - test_k$expected)^2 / test_k$expected, 2)    # Beitrag jedes Feldes; der größte: 28.90
# Deutung: starker Zusammenhang (über 0,6). Am meisten trägt das Feld (18 bis 29, Social Media) bei: 48 statt
# der erwarteten 22,5 Personen. Jüngere kommen vor allem über Social Media, Ältere über den Newsletter.
# Bei Tafeln mit erwarteten Häufigkeiten unter 5 warnt chisq.test(). Die Warnung betrifft den statistischen
# Test, nicht die beschreibende Kennzahl.

# ============================================================
# Aufgabe 3: Streudiagramm, Kovarianz und Korrelation
# ============================================================

# a) Zehn Lieferwagen: Alter in Jahren, Reparaturkosten im Jahr in 100 Euro (fiktiv)
alter <- c(1, 2, 3, 3, 4, 5, 6, 7, 9, 10)
kosten <- c(2.5, 8, 13.5, 8.5, 15, 14.5, 20, 22.5, 24.5, 26)
plot(alter, kosten, pch = 19, col = navy,
     xlab = "Alter in Jahren", ylab = "Reparaturkosten in 100 Euro",
     main = "Zehn Lieferwagen")
abline(v = mean(alter), h = mean(kosten), lty = 2, col = "grey50")   # teilt in vier Felder

# b) Kovarianz mit 1/n und Korrelation
cov_n <- function(x, y) mean((x - mean(x)) * (y - mean(y)))
s_xy <- cov_n(alter, kosten)
s_xy                                       # 20
mean(alter * kosten) - mean(alter) * mean(kosten)   # 20, Verschiebungssatz
cov(alter, kosten)                         # 22.22: Teiler n − 1
s_x <- sqrt(mean((alter - mean(alter))^2))       # Wurzel aus 8
s_y <- sqrt(mean((kosten - mean(kosten))^2))     # Wurzel aus 54
s_xy / (s_x * s_y)                         # 0.9623
cor(alter, kosten)                         # 0.9623: Bei r kürzt sich der Teiler heraus.
# Deutung: starker positiver linearer Zusammenhang: Ältere Wagen haben im Mittel höhere Reparaturkosten.
# Eine Ursache belegt r nicht; ältere Wagen sind oft auch mehr gefahren.

# c) Zwei Fonds: monatliche Wertänderung in %, sechs Monate (fiktiv)
fonds_A <- c(2.0, -6.5, -3.0, 5.5, -1.0, 3.0)
fonds_B <- c(1.0, -5.0, -4.0, 4.5, 0.5, -1.5)
plot(fonds_A, fonds_B, pch = 19, col = navy, xlab = "Fonds A: Änderung in %",
     ylab = "Fonds B: Änderung in %", main = "Monatliche Wertänderung")
c(mean(fonds_A), mean(fonds_B))            # 0  −0.75
cov_n(fonds_A, fonds_B)                    # 11.04
cor(fonds_A, fonds_B)                      # 0.865
# Deutung: starker positiver linearer Zusammenhang; vermutlich folgen beide Fonds demselben Markt.
# Dass Fonds A den Wert von Fonds B bewegt, folgt daraus nicht.

# ============================================================
# Aufgabe 4: Rangkorrelation nach Spearman und Grenzen von r
# ============================================================

# a) Sechs Cafés, bewertet nach Service und Essen, ordinal (fiktiv)
stufen <- c("sehr gut", "gut", "befriedigend", "ausreichend")
service <- factor(c("sehr gut", "gut", "gut", "befriedigend", "befriedigend", "ausreichend"), levels = stufen, ordered = TRUE)
essen <- factor(c("gut", "sehr gut", "gut", "befriedigend", "ausreichend", "ausreichend"), levels = stufen, ordered = TRUE)
service_num <- as.integer(service)         # 1 2 2 3 3 4: Position in der Rangfolge
essen_num <- as.integer(essen)             # 2 1 2 3 4 4
rank(service_num)                          # 1 2.5 2.5 4.5 4.5 6: Bindungen erhalten den mittleren Rang
rank(essen_num)                            # 2.5 1 2.5 4 5.5 5.5
cor(rank(service_num), rank(essen_num))    # 0.818
cor(service_num, essen_num, method = "spearman")   # 0.818, dasselbe
# Vereinfachte Formel, eigentlich nur ohne Bindungen erlaubt:
d <- rank(service_num) - rank(essen_num)
1 - 6 * sum(d^2) / (6 * (6^2 - 1))         # 0.829: bei Bindungen nur eine Näherung
# Deutung: starker positiver Zusammenhang: Cafés mit besserem Service haben meist auch besseres Essen.
# Eine Ursache lässt sich daraus nicht ablesen.

# b) Unkorreliert, aber abhängig: y = x²
x <- seq(-3, 3, by = 0.5)
y <- x^2
plot(x, y, pch = 19, col = navy, main = "y = x²: perfekt abhängig, aber r = 0")
round(cor(x, y), 10)                       # 0
round(cor(x, y, method = "spearman"), 10)  # 0
# Deutung: y hängt vollständig von x ab, trotzdem sind r und r_SP gleich 0.
# r misst nur lineare, r_SP nur monotone Zusammenhänge; die Parabel ist weder noch.
# Aus r = 0 folgt also nicht, dass die Merkmale unabhängig sind.

# c) Monoton, aber nicht linear
x2 <- 1:10
y2 <- exp(x2 / 2)
plot(x2, y2, pch = 19, col = navy, main = "monoton steigend, aber gekrümmt")
cor(x2, y2)                                # 0.865
cor(x2, y2, method = "spearman")           # 1
# Deutung: Die Rangfolgen stimmen perfekt überein (r_SP = 1); die Punkte liegen aber nicht
# auf einer Geraden, deshalb ist r kleiner als 1.


# ============================================================
# Aufgabe 5 (freiwillig): zwei Würfel
# ============================================================

# Alle 36 gleich wahrscheinlichen Ergebnisse als Datensatz
wuerfe <- expand.grid(X = 1:6, Y = 1:6)
nrow(wuerfe)                               # 36

# a) X und Y: Ist jedes Feld das Produkt der Randhäufigkeiten?
h_xy <- prop.table(table(wuerfe$X, wuerfe$Y))
h_unab <- outer(rowSums(h_xy), colSums(h_xy))
all.equal(as.vector(h_xy), as.vector(h_unab))   # TRUE: empirisch unabhängig

# b) X und Augensumme X + Y
h_xs <- prop.table(table(X = wuerfe$X, Summe = wuerfe$X + wuerfe$Y))
round(addmargins(h_xs) * 36)               # in 36steln
h_unab2 <- outer(rowSums(h_xs), colSums(h_xs))
isTRUE(all.equal(as.vector(h_xs), as.vector(h_unab2)))   # FALSE: nicht unabhängig
c_stern(table(wuerfe$X, wuerfe$X + wuerfe$Y))   # 0.7385: starker Zusammenhang

# c) Bedingte Häufigkeiten
bed_zeile <- prop.table(table(X = wuerfe$X, Summe = wuerfe$X + wuerfe$Y), margin = 1)
bed_zeile["2", "4"]                        # h(X + Y = 4 | X = 2) = 1/6
bed_spalte <- prop.table(table(X = wuerfe$X, Summe = wuerfe$X + wuerfe$Y), margin = 2)
bed_spalte["5", "8"]                       # h(X = 5 | X + Y = 8) = 1/5
# Deutung: Zeigt der erste Würfel eine 2, ist die Summe 4 nur bei einer 2 des zweiten Würfels
# möglich (1 von 6 Fällen). Ist die Summe 8, kommen fünf Paare in Frage, (2,6) bis (6,2),
# davon eines mit X = 5.
