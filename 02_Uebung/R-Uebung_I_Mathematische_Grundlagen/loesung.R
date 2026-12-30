# R-Übung I: Mathematische Grundlagen in R
# Musterlösung
# Angewandte Mathematik und Statistik, Prof. Dr. Daniel Ambach, Stand 30.12.2026
# Zahlen hinter einem Befehl zeigen die Ausgabe von R (Dezimalpunkt); Deutungen mit Dezimalkomma.
# Themen: Mengen, Intervalle, Runden, Summenzeichen
#
# Ausführen: Zeile für Zeile mit Strg+Enter (Mac: Cmd+Enter) oder ganz mit „Source“.
# Für diese Übung brauchst du keine Daten und keine Zusatzpakete.


# ============================================================
# Aufgabe 1: Vektoren und Mengen darstellen
# ============================================================

# a) Die Menge M = {2, 4, 6, 8, 10} explizit, also durch Aufzählen:
M <- c(2, 4, 6, 8, 10)
M

# Implizit, also über eine Eigenschaft: alle x aus 1, …, 10, die gerade sind.
# %% ist der Rest der ganzzahligen Division; x %% 2 == 0 heißt „x ist gerade“.
x <- 1:10
M_implizit <- x[x %% 2 == 0]
M_implizit

# Dieselbe Menge auch mit seq():
seq(2, 10, by = 2)

# Sind beide Darstellungen dieselbe Menge? setequal() vergleicht als Mengen.
setequal(M, M_implizit)   # TRUE

# b) Element oder kein Element: %in%
4 %in% M      # TRUE:  4 ∈ M
12 %in% M     # FALSE: 12 ∉ M

# Teilmenge: A = {4, 6, 8} liegt ganz in M, wenn jedes Element von A in M liegt.
A <- c(4, 6, 8)
all(A %in% M)     # TRUE, also A ⊆ M
# Echte Teilmenge: zusätzlich hat M mindestens ein Element, das nicht in A liegt.
all(A %in% M) && any(!(M %in% A))   # TRUE, also A ist echte Teilmenge von M

# c) Die Buchstaben des Wortes STATISTIK als Menge
buchstaben <- strsplit("STATISTIK", "")[[1]]
buchstaben              # 9 Buchstaben mit Wiederholungen
unique(buchstaben)      # S, T, A, I, K
length(unique(buchstaben))   # 5
# Deutung: Eine Menge enthält jedes Element nur einmal („wohlunterschieden“).
# Der Vektor hat 9 Einträge, die Menge nur 5 Elemente.


# ============================================================
# Aufgabe 2: Mengenoperationen
# ============================================================

# Grundmenge und drei Mengen
Omega <- 1:8
A <- 1:4
B <- 3:6
C <- 7:8

# a) Schnitt, Vereinigung, Differenz, Komplement
intersect(A, B)       # A ∩ B = {3, 4}
union(A, B)           # A ∪ B = {1, 2, 3, 4, 5, 6}; 3 und 4 zählen nur einmal
setdiff(A, B)         # A \ B = {1, 2}
setdiff(B, A)         # B \ A = {5, 6}: Die Reihenfolge zählt.
A_quer <- setdiff(Omega, A)
A_quer                # Komplement von A in Omega: {5, 6, 7, 8}

# b) Rechenregeln prüfen
setequal(union(A, A_quer), Omega)     # TRUE: A ∪ Ā = Ω
length(intersect(A, A_quer)) == 0     # TRUE: A ∩ Ā = ∅
B_quer <- setdiff(Omega, B)
setequal(setdiff(A, B), intersect(A, B_quer))   # TRUE: A \ B = A ∩ B̄

# c) Disjunkt heißt: kein gemeinsames Element
intersect(A, C)                  # integer(0), die leere Menge
length(intersect(A, C)) == 0     # TRUE, A und C sind disjunkt

# d) M2 = {x ∈ ℤ : x² ≤ 25} und K = {x ∈ ℤ : x − 5 ≥ 5}
# R kann nur endlich viele Zahlen speichern. Wir nehmen deshalb einen Ausschnitt
# der ganzen Zahlen, hier von −20 bis 20, und filtern mit der Eigenschaft.
z <- -20:20
M2 <- z[z^2 <= 25]
M2                    # −5, −4, …, 4, 5
K_ausschnitt <- z[z - 5 >= 5]
K_ausschnitt          # 10, 11, …, 20; in Wahrheit geht K unendlich weiter
intersect(M2, K_ausschnitt)    # leer: M2 und K sind disjunkt
union(M2, K_ausschnitt)
# Deutung: M2 ist endlich und passt vollständig in den Ausschnitt.
# K ist unendlich, R zeigt nur die Elemente bis 20. M2 ∪ K lässt sich deshalb
# in R nicht vollständig aufschreiben, nur von Hand: {−5, …, 5, 10, 11, …}.


# ============================================================
# Aufgabe 3: Intervalle mit logischen Ausdrücken
# ============================================================

# I1 = [1; 3] und I2 = (2; 4]
x <- seq(0, 5, by = 0.5)
x

# a) Eckige Klammer: <= bzw. >=; runde Klammer: < bzw. >
in_I1 <- x >= 1 & x <= 3
in_I2 <- x > 2 & x <= 4
data.frame(x, in_I1, in_I2)

# b) Schnitt mit &, Vereinigung mit |, Differenz mit & !
x[in_I1 & in_I2]      # 2.5 und 3: passt zu I1 ∩ I2 = (2; 3]
x[in_I1 | in_I2]      # 1 bis 4: passt zu I1 ∪ I2 = [1; 4]
x[in_I1 & !in_I2]     # 1, 1.5, 2: passt zu I1 \ I2 = [1; 2]
# Deutung: Der Randwert 2 gehört zu I1, aber nicht zu I2 (runde Klammer).
# Deshalb liegt 2 in I1 \ I2 und nicht im Schnitt. Der Wert 3 gehört zu beiden.

# c) Unbeschränktes Intervall [3, ∞): Auf der Seite von ∞ gibt es keine Grenze.
x[x >= 3]
# Halboffene Klassen [b_{j-1}, b_j) wie in Abschnitt II: untere Grenze dabei, obere nicht
x[x >= 1 & x < 2]     # 1 und 1.5, aber nicht 2


# ============================================================
# Aufgabe 4: Runden
# ============================================================

# a) 2,75199263 auf 5, 4, …, 0 Nachkommastellen 
zahl <- 2.75199263
round(zahl, digits = 5:0)
# Im Vektor druckt R alle Zahlen mit gleich vielen Stellen (2.75200, 2.80000, …).
round(zahl, 4)                        # einzeln: 2.752, weil R Nullen am Ende weglässt
# Mit sprintf() siehst du genau die gewünschte Zahl von Stellen:
sprintf("%.4f", round(zahl, 4))       # "2.7520": Die Null gehört zum Ergebnis.
sprintf("%.*f", 5:0, round(zahl, 5:0))   # alle sechs Rundungen untereinander

# b) Eine 5 als letzte Ziffer
round(c(0.5, 1.5, 2.5, 3.5, -2.5))    # 0  2  2  4  -2
# Kaufmännisch gerundet wäre es 1  2  3  4  -3.
# Deutung: round() rundet eine exakt folgende 5 zur geraden Ziffer (Norm IEC 60559).
# Das weicht vom kaufmännischen Runden ab.
round(-2.75, 1)    # −2.8: Betrag runden, Vorzeichen behalten; hier stimmen beide Regeln überein

# c) Rundungsfehler: erst am Ende runden
drittel <- 1 / 3
sum(rep(drittel, 3))              # 1
sum(rep(round(drittel, 2), 3))    # 0.99
# Deutung: Wer mit gerundeten Zwischenergebnissen weiterrechnet, verfälscht das Ergebnis.


# ============================================================
# Aufgabe 5: Summenzeichen, cumsum() und prod()
# ============================================================

# a) Einfache Summen
sum(1:5)                 # 15
n <- 100
sum(1:n)                 # 5050
n * (n + 1) / 2          # 5050, dieselbe Zahl über die Formel
sum(2^(0:3))             # 1 + 2 + 4 + 8 = 15, Index beginnt bei 0

# b) Rechenregeln mit zehn Tagesrenditen eines Fonds in % (fiktiv)
r <- c(-1.2, -0.6, 0.1, 0.1, 0.4, 0.6, 0.8, 1.2, 1.6, 6.7)
length(r)          # n = 10
sum(r)             # 9.7
a <- c(1, 2)
b <- c(3, 4)
sum(a + b) == sum(a) + sum(b)   # TRUE: Summe aufteilen
sum(3 * r)                       # 29.1
3 * sum(r)                       # 29.1: Konstante ausklammern
sum(rep(5, 10))                  # 50 = 10 · 5: Konstante summieren
sum(a * b)                       # 1·3 + 2·4 = 11
sum(a) * sum(b)                  # 3 · 7 = 21, also NICHT dasselbe
sum(r^2)                         # 51.87
sum(r)^2                         # 94.09: Σ x² ist nicht (Σ x)²
# Deutung: Summen darf man aufteilen und Konstanten ausklammern,
# Produkte und Quadrate aber nicht einfach „durchziehen“.

# Vorgriff auf Abschnitt III: Die Abweichungen vom Mittel summieren sich zu 0.
sum(r - mean(r))           # 0 bis auf einen winzigen Rundungsrest der Gleitkommazahlen
round(sum(r - mean(r)), 10)

# c) Kumulierte Summen und Produkte
cumsum(1:5)        # 1  3  6  10  15: jede Zahl ist die Summe bis zu dieser Stelle
prod(1:5)          # 1 · 2 · 3 · 4 · 5 = 120
factorial(5)       # 120, die Fakultät 5!

# Nutzerzahl einer App in Tausend, Januar bis April (fiktiv)
p <- c(640, 800, 920, 690)
q <- p[-1] / p[-length(p)]     # Wachstumsfaktoren p_i / p_(i−1)
q                              # 1.25  1.15  0.75
prod(q)                        # 1.078125
690 / 640                      # 1.078125: Das Produkt der Faktoren ist Endwert durch Startwert.
cumprod(q) * 640               # 800  920  690: Mit den Faktoren erreicht man jeden Monatswert.

# d) Doppelsumme über eine Tabelle: 200 Personen, Newsletter abonniert und Kauf im letzten Monat (fiktiv)
H <- matrix(c(45, 35,
              40, 80), nrow = 2, byrow = TRUE,
            dimnames = list(Newsletter = c("ja", "nein"), Kauf = c("ja", "nein")))
H
sum(H)          # 200: Doppelsumme über alle Zeilen j und Spalten k
rowSums(H)      # 80 120: Summe je Zeile
colSums(H)      # 85 115: Summe je Spalte
sum(rowSums(H)) == sum(colSums(H))   # TRUE: Reihenfolge der Summation egal


# ============================================================
# Aufgabe 6 (freiwillig): kaufmännisch runden mit einer eigenen Funktion
# ============================================================

# Idee: Betrag mit 10^k multiplizieren, 0,5 addieren, abschneiden, zurückteilen,
# Vorzeichen wieder anbringen. Der winzige Zuschlag 1e-9 fängt Darstellungsfehler ab.
runden_kfm <- function(x, k = 0) {
  sign(x) * floor(abs(x) * 10^k + 0.5 + 1e-9) / 10^k
}

runden_kfm(c(0.5, 1.5, 2.5, 3.5, -2.5))   # 1  2  3  4  -3
round(c(0.5, 1.5, 2.5, 3.5, -2.5))        # 0  2  2  4  -2
runden_kfm(2.75199263, 5:0)               # wie in Aufgabe 4 a
runden_kfm(-2.75, 1)                      # −2.8

# Warum der Zuschlag? 2,675 ist im Rechner nicht exakt darstellbar:
print(2.675, digits = 20)     # 2.6749999999999998224, also knapp unter 2,675
round(2.675, 2)               # 2.67, obwohl kaufmännisch 2,68 herauskäme
runden_kfm(2.675, 2)          # 2.68
# Deutung: Rechner speichern Dezimalzahlen binär und damit oft minimal ungenau.
# Bei Ergebnissen genau auf der Grenze …5 deshalb nachprüfen, wie gerundet wurde.
