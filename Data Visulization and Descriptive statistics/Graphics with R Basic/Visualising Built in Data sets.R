
sessionInfo()    

# Load the stats4 package for maximum likelihood estimation (if not already loaded)
if (!require(datasets)) {
  install.packages("datasets")
  library(datasets)
}
library(datasets)


data()              #To view all the built in data sets in R
data("mtcars")      #to view a specific data set
head(mtcars)        #First few rows of the data set
dim(mtcars)         #Dimension of the data set

#to view complete data set in a separate window
library(utils)
View(mtcars)


# create a scatter plot of mtcars data 
plot(mtcars$wt, mtcars$mpg, 
     xlab = "Weight (1000 lbs)", 
     ylab = "Miles per gallon (mpg)", 
     main = "Scatter plot of weight vs. mpg")

cor.test(mtcars$wt, mtcars$mpg)         #Hypothesis test for Correlation coefficient
print(cor.test(mtcars$wt, mtcars$mpg))


#simple chart with different styles
x1=1:10
x2=1:10
#par(mfrow=c(2,3))   #graphical parameter (2 rows and 3 columns)
plot(x1,x2,type="l",main="type='l'",lwd=6)
plot(x1,x2,type="s",main="type='s'",lwd=5)
plot(x1,x2,type="p",main="type='p'",lwd=4)
plot(x1,x2,type="o",main="type='o'",lwd=3)
plot(x1,x2,type="b",main="type='b'",lwd=2)
plot(x1,x2,type="h",main="type='h'",lwd=1)


# Simple Boxplot
boxplot(mtcars$mpg,col=2)#col show color of the box

#showing data points on boxplot

#stripchart(mtcars$mpg, method = "jitter",  vertical = TRUE,pch = 19, add = TRUE, col = "green")

#lets try another data set to create multiple boxplots
trees
head(trees)
boxplot(trees, col = rainbow(ncol(trees)))

#results of boxplot
res <- boxplot(trees)
res
#stacked data (alternative way)
stacked_df <- stack(trees)
head(stacked_df)
# Equivalent to:
boxplot(stacked_df$values ~ stacked_df$ind,
        col = rainbow(ncol(trees)))

#boxplot for all the variables by using library reshape
library(reshape)
meltData <- melt(mtcars)
boxplot(data=meltData, value~variable)

#boxplot by group in R
head(chickwts)
colnames(chickwts)

boxplot(chickwts$weight ~ chickwts$feed)
boxplot(weight ~ feed, data = chickwts) # Equivalent

#to show data points for each box plot
stripchart(chickwts$weight ~ chickwts$feed, vertical = TRUE, method = "jitter",
           pch = 19, add = TRUE, col = 1:length(levels(chickwts$feed)))

#Boxplot and histogram
x<-rnorm(100)
layout(mat=matrix(c(1,2),2,1,byrow=TRUE),height=c(2,4))
par(mar=c(4,3,1,2))
boxplot(x,horizontal=TRUE,outline=FALSE,ylim=c(-4,4))
hist(x,xlim=c(-4,4))