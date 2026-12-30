# R-Beispiel 6: Normalverteilung
# Angewandte Mathematik und Statistik (AMS02), zu Lernvideo VII.7 Normalverteilung

# Dichten dreier Normalverteilungen im Vergleich
mu <- c(0, 2, -2)       # Erwartungswerte
sigma <- c(1, 0.5, 2)   # Standardabweichungen
x <- seq(-7, 7, length.out = 1000)

plot(x, dnorm(x, mean = mu[1], sd = sigma[1]), type = "l", lwd = 2,
     ylim = c(0, 0.8), xlab = "x", ylab = "Dichte",
     main = "Dichten von Normalverteilungen")
lines(x, dnorm(x, mean = mu[2], sd = sigma[2]), col = 2, lwd = 2)
lines(x, dnorm(x, mean = mu[3], sd = sigma[3]), col = 3, lwd = 2)
legend("topright", col = 1:3, lwd = 2,
       legend = c("mu = 0, sigma = 1", "mu = 2, sigma = 0,5", "mu = -2, sigma = 2"))
