
# Example 1.pie chart
x <- c(10, 30, 60, 10, 50);
 labels <- c("one", "two", "three", "four", "five");
 pie(x, labels, main="Pie Chart");
 
# Example 2
require(grDevices)
pie(rep(1, 24), col = rainbow(24), radius = 0.9)

#Example 3
pie.sales <- c(0.12, 0.3, 0.26, 0.16, 0.04, 0.12)
names(pie.sales) <- c("Blueberry", "Cherry","Apple", "Boston Cream", "Other", "Vanilla Cream")
pie(pie.sales)       # default colours
pie(pie.sales, col = c("purple", "violetred1", "green3","cornsilk", "cyan", "white"))
pie(pie.sales, col = gray(seq(0.4, 1.0, length.out = 6)))
pie(pie.sales, density = 10, angle = 15 + 10 * 1:6)
pie(pie.sales, clockwise = TRUE, main = "pie(*, clockwise = TRUE)")
segments(0, 0, 0, 1, col = "red", lwd = 2)
text(0, 1, "init.angle = 90", col = "red")

#Example 4
n <- 200
pie(rep(1, n), labels = "", col = rainbow(n), border = NA,
    main = "Pie chart")

#Example 5
## Another case showing pie() is rather fun than science:
## (original by FinalBackwardsGlance on http://imgur.com/gallery/wWrpU4X)

pie(c(Sky = 78, "Sunny side of pyramid" = 17, "Shady side of pyramid" = 5),
    init.angle = 315, col = c("deepskyblue", "yellow", "yellow3"), border = FALSE)

#Example 6

library(plotrix)
x <- c(10, 30, 60, 10, 50);
labels <- c("one", "two", "three", "four", "five");
pie3D(x, labels=labels, explode=0.1, main="Pie Chart")


#Activity 1
# Create data for the graph.
x <- c(21, 62, 10, 53)
labels <- c("London", "New York", "Singapore", "Mumbai")

# Plot the chart.Add title and colors (green,yellow,red and blue to the segments)
# Construct a 3D plot by using plotrix package


 


