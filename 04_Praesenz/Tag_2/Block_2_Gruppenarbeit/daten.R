# Präsenztag 2, Block 2: Datensätze für die Gruppenarbeit
# Dieses Skript musst du nicht ändern; gruppenarbeit.R ruft es auf.
# Alle vier Datensätze sind in R enthalten (Paket datasets). Einheiten sind umgerechnet, Namen übersetzt.
# Quellen und Beschreibung: ?mtcars, ?airquality, ?iris, ?attitude
#
# Ergebnis: d mit den Spalten x, y (metrisch) und gruppe (nominal oder ordinal), dazu die Beschriftungen in info.

if (!exists("gruppe")) stop("Lege zuerst fest: gruppe <- \"A\" (oder B, C, D)")

if (gruppe == "A") {
  d <- data.frame(x = round(mtcars$wt * 453.592), y = round(235.215 / mtcars$mpg, 1),
                  gruppe = ifelse(mtcars$am == 1, "Schaltung", "Automatik"))
  info <- list(titel = "32 Autos, Modelle 1973/74 (Motor Trend)", x = "Gewicht in kg",
               y = "Verbrauch in Liter je 100 km", gruppe = "Getriebe", prognose = c(1500, 4000))
} else if (gruppe == "B") {
  d <- data.frame(x = round((airquality$Temp - 32) * 5 / 9, 1), y = airquality$Ozone,
                  gruppe = factor(airquality$Month, levels = 5:9, labels = c("Mai", "Juni", "Juli", "August", "September")))
  info <- list(titel = "Luftqualität in New York, 153 Tage, Mai bis September 1973", x = "Tageshöchsttemperatur in °C",
               y = "Ozon in ppb", gruppe = "Monat", prognose = c(30, 5))
} else if (gruppe == "C") {
  d <- data.frame(x = iris$Sepal.Length, y = iris$Sepal.Width, gruppe = as.character(iris$Species))
  info <- list(titel = "150 Schwertlilien von drei Arten", x = "Länge des Kelchblatts in cm",
               y = "Breite des Kelchblatts in cm", gruppe = "Art", prognose = c(6, 12))
} else if (gruppe == "D") {
  d <- data.frame(x = attitude$complaints, y = attitude$rating,
                  gruppe = ifelse(attitude$learning > median(attitude$learning), "hoch", "niedrig"))
  info <- list(titel = "Befragung in 30 Abteilungen eines Finanzunternehmens", x = "Umgang mit Beschwerden (% positive Antworten)",
               y = "Gesamturteil (% positive Antworten)", gruppe = "Lernmöglichkeiten", prognose = c(60, 10))
} else {
  stop("gruppe muss A, B, C oder D sein")
}
cat("Gruppe ", gruppe, ": ", info$titel, "\n  x: ", info$x, "\n  y: ", info$y, "\n  gruppe: ", info$gruppe, "\n", sep = "")
