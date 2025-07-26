library(vioplot)


# Example 1 ---------------------------------------------------------------

x1 <- mtcars$mpg[mtcars$cyl==4]
x2 <- mtcars$mpg[mtcars$cyl==6]
x3 <- mtcars$mpg[mtcars$cyl==8]
vioplot(x1, x2, x3, 
        names=c("4 cyl", "6 cyl", "8 cyl"), col="gold")
title("Violin Plots of Miles Per Gallon")

# Example 2 ---------------------------------------------------------------


x <- c(1705.30,1616.40,453.60,2116.50,1278.20,198.30,123.80,98.10,348.20,1506.90,1186.60,121.30,468.30,543.20,118.60,1011.70,336.90,2044.10,975.70,121.90,163.40,335.60,72.00,896.40,387.60,2130.40,421.30,221.00,128.70,165.40,600.70
       ,69.40,1040.20,108.50,214.10,323.00,1051.00,1132.40,972.60,170.60,650.00,1186.40,1050.50,442.50,37.90,284.50,422.30,155.90,259.70,1501.40,104.10,188.30,83.30,330.90,433.20,390.00,212.10,310.10,69.60,122.60,476.60,228.90
       ,241.40,69.20,687.20,67.30,626.20,214.30,304.30,949.90,584.90,2455.80,139.50,266.00,76.00,1411.70,156.40,972.90,258.70,186.90,227.50,138.40,734.60,358.90)
vioplot(x,names="CFDNA")

hist(x, probability = TRUE, col = "grey", axes = TRUE,
     main = "Histogram", xlab = "cfDNA",  ylab = "y")

lines(density(x), lwd = 2, col = "red")
par(new = TRUE)
vioplot(data, horizontal = TRUE, yaxt = "n", axes = FALSE,
        col = rgb(0, 1, 1, alpha = 0.15))
# Example 3:Multimodal data
n <- 10000
ii <- rbinom(n, 1, 0.5)
data <- rnorm(n, mean = 130, sd = 10) * ii +
  rnorm(n, mean = 80, sd = 5) * (1 - ii)

# Histogram
hist(data, probability = TRUE, col = "grey", axes = FALSE,
     main = "voilin plot", xlab = "data",  ylab = "y")

# X-axis
axis(1)

# Density
lines(density(data), lwd = 2, col = "red")

# Add violin plot
par(new = TRUE)
vioplot(data, horizontal = TRUE, yaxt = "n", axes = FALSE,
        col = rgb(0, 1, 1, alpha = 0.15))

#Example 4:Bimodal data
n <- 10000
data <- rnorm(n, mean = 130, sd = 10) 

# Histogram
hist(data, probability = TRUE, col = "grey", axes = FALSE,
     main = "voilin plot", xlab = "data",  ylab = "y")

# X-axis
axis(1)

# Density
lines(density(data), lwd = 2, col = "red")

# Add violin plot
par(new = TRUE)
vioplot(data, horizontal = TRUE, yaxt = "n", axes = FALSE,
        col = rgb(0, 1, 1, alpha = 0.15))




