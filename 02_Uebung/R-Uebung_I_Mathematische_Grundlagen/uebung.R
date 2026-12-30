# R-Übung I: Mathematische Grundlagen in R
# Gerüst zum Ausfüllen
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Themen: Mengen, Intervalle, Runden, Summenzeichen
#
# So arbeitest du mit diesem Skript:
# - Zeile für Zeile ausführen mit Strg+Enter (Mac: Cmd+Enter); Ergebnisse erscheinen in der Konsole.
# - An jeder Stelle mit „# TODO“ ergänzt du Code. Vorgegebene Befehle in Kommentaren
#   aktivierst du, indem du das „# “ am Zeilenanfang löschst (oder Strg+Umschalt+C).
# - Notiere deine Deutung jeweils als Kommentar unter dem Code.
# - Das Skript läuft in dieser Form ohne Fehler; nach jeder Ergänzung sollte es so bleiben.
# Für diese Übung brauchst du keine Daten und keine Zusatzpakete.


# ============================================================
# Aufgabe 1: Vektoren und Mengen darstellen
# ============================================================

# a) Die Menge M = {2, 4, 6, 8, 10}, explizit durch Aufzählen:
M <- c(2, 4, 6, 8, 10)
M

# Implizit über eine Eigenschaft: alle x aus 1, …, 10, die gerade sind.
# Tipp: x %% 2 ist der Rest bei Division durch 2; gerade heißt x %% 2 == 0.
x <- 1:10
# TODO: M_implizit <- x[ ... ]
# TODO: Dieselbe Menge mit seq(2, 10, by = ...)
# TODO: Mit setequal(M, M_implizit) prüfen, ob beide Darstellungen dieselbe Menge sind.

# b) Element oder kein Element: Der Operator %in% liefert TRUE oder FALSE.
# TODO: Liegt 4 in M? Liegt 12 in M?

# Ist A = {4, 6, 8} eine Teilmenge von M?
A <- c(4, 6, 8)
# TODO: all(A %in% M)
# TODO: echte Teilmenge? Tipp: zusätzlich any(!(M %in% A))

# c) Die Buchstaben des Wortes STATISTIK
buchstaben <- strsplit("STATISTIK", "")[[1]]
buchstaben
# TODO: Mit unique() die Menge der Buchstaben bilden und mit length() zählen.
# Deutung:


# ============================================================
# Aufgabe 2: Mengenoperationen
# ============================================================

Omega <- 1:8
A <- 1:4
B <- 3:6
C <- 7:8

# a) Schnitt, Vereinigung, Differenz, Komplement
intersect(A, B)     # Beispiel: A ∩ B
# TODO: A ∪ B mit union()
# TODO: A \ B und B \ A mit setdiff()
# TODO: Komplement von A in Omega
# A_quer <- setdiff( ... )

# b) Rechenregeln prüfen (Ergebnis jeweils TRUE?)
# TODO: A ∪ Ā = Ω          Tipp: setequal(union(A, A_quer), Omega)
# TODO: A ∩ Ā = ∅          Tipp: length(intersect( ... )) == 0
# TODO: A \ B = A ∩ B̄

# c) Sind A und C disjunkt?
# TODO:

# d) M2 = {x ∈ ℤ : x² ≤ 25} und K = {x ∈ ℤ : x − 5 ≥ 5}
# R kann nur endlich viele Zahlen speichern; wir nehmen den Ausschnitt −20 bis 20.
z <- -20:20
# TODO: M2 <- z[ ... ]
# TODO: K_ausschnitt <- z[ ... ]
# TODO: M2 ∩ K und M2 ∪ K
# Deutung: Was zeigt R von K, was nicht?


# ============================================================
# Aufgabe 3: Intervalle mit logischen Ausdrücken
# ============================================================

# I1 = [1; 3] und I2 = (2; 4]; wir prüfen die Werte 0; 0,5; 1; …; 5.
x <- seq(0, 5, by = 0.5)

# a) Eckige Klammer: <= oder >=; runde Klammer: < oder >
in_I1 <- x >= 1 & x <= 3
# TODO: in_I2 <- ...
# data.frame(x, in_I1, in_I2)

# b) Schnitt mit &, Vereinigung mit |, Differenz mit & !
# TODO: x[in_I1 & in_I2]
# TODO: x[in_I1 | in_I2]
# TODO: x[in_I1 & !in_I2]
# Deutung: Wohin gehört der Randwert 2, wohin der Randwert 3?

# c) Das unbeschränkte Intervall [3, ∞) und eine halboffene Klasse [1, 2)
# TODO:


# ============================================================
# Aufgabe 4: Runden
# ============================================================

# a) 2,75199263 auf 5, 4, …, 0 Nachkommastellen
zahl <- 2.75199263
# TODO: round(zahl, digits = 5:0)
# TODO: round(zahl, 4) einzeln ansehen und mit sprintf("%.4f", round(zahl, 4)) vergleichen

# b) Eine 5 als letzte Ziffer
# TODO: round(c(0.5, 1.5, 2.5, 3.5, -2.5))
# Deutung: Was würde kaufmännisches Runden ergeben? Was macht R anders?

# c) Rundungsfehler
drittel <- 1 / 3
# TODO: sum(rep(drittel, 3)) mit sum(rep(round(drittel, 2), 3)) vergleichen


# ============================================================
# Aufgabe 5: Summenzeichen, cumsum() und prod()
# ============================================================

# a) Einfache Summen
sum(1:5)
# TODO: Summe 1 + 2 + … + 100 mit sum() und mit der Formel n * (n + 1) / 2
# TODO: Summe 2^i für i von 0 bis 3

# b) Rechenregeln mit zehn Tagesrenditen eines Fonds in % (fiktiv)
r <- c(-1.2, -0.6, 0.1, 0.1, 0.4, 0.6, 0.8, 1.2, 1.6, 6.7)
a <- c(1, 2)
b <- c(3, 4)
# TODO: sum(3 * r) mit 3 * sum(r) vergleichen
# TODO: sum(rep(5, 10)) mit 10 * 5 vergleichen
# TODO: sum(a * b) mit sum(a) * sum(b) vergleichen
# TODO: sum(r^2) mit sum(r)^2 vergleichen
# TODO: sum(r - mean(r)); warum steht da keine glatte 0?

# c) Kumulierte Summen und Produkte
# TODO: cumsum(1:5) und prod(1:5)
p <- c(640, 800, 920, 690)      # Nutzerzahl einer App in Tausend, Januar bis April (fiktiv)
q <- p[-1] / p[-length(p)]      # Wachstumsfaktoren
# TODO: q, prod(q) und 690 / 640 vergleichen

# d) Doppelsumme über eine Tabelle: 200 Personen, Newsletter und Kauf (fiktiv)
H <- matrix(c(45, 35,
              40, 80), nrow = 2, byrow = TRUE,
            dimnames = list(Newsletter = c("ja", "nein"), Kauf = c("ja", "nein")))
H
# TODO: sum(H), rowSums(H), colSums(H)


# ============================================================
# Aufgabe 6 (freiwillig): kaufmännisch runden mit einer eigenen Funktion
# ============================================================

# Vervollständige die Funktion: Betrag mal 10^k, plus 0,5, abschneiden mit floor(),
# durch 10^k teilen, Vorzeichen mit sign(x) wieder anbringen.
runden_kfm <- function(x, k = 0) {
  NA   # TODO: ersetzen
}
# TODO: runden_kfm(c(0.5, 1.5, 2.5, 3.5, -2.5)) mit round() vergleichen
# TODO: round(2.675, 2) ansehen; print(2.675, digits = 20) erklärt das Ergebnis.
