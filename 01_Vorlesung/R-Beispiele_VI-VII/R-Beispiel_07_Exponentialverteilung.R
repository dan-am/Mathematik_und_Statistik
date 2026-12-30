# R-Beispiel 7: Exponentialverteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.8 Exponentialverteilung

# Dichten der Exponentialverteilung für drei Raten lambda
curve(dexp(x, rate = 0.5), from = 0, to = 10, ylim = c(0, 1.5), lwd = 2,
      col = "blue", xlab = "x", ylab = "Dichte",
      main = "Dichten der Exponentialverteilung")
curve(dexp(x, rate = 1), from = 0, to = 10, add = TRUE, lwd = 2, col = "red")
curve(dexp(x, rate = 1.5), from = 0, to = 10, add = TRUE, lwd = 2, col = "darkgreen")

legend("topright", col = c("blue", "red", "darkgreen"), lwd = 2,
       legend = c("lambda = 0,5", "lambda = 1", "lambda = 1,5"))
