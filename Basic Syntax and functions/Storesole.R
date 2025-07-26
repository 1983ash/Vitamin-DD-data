library(plotfunctions)
library(utils)
library(ggplot2)
install.packages("readxl")
library("readxl")
mydata<-read_excel("C:\\Users\\DR.Ayesha\\Downloads\\Storesol.xlsx")
mydata
View(mydata)
head(mydata)
Age<-(mydata$Age)

mean(m)
hist(m)
hist(Age,probability = FALSE,xlab="hello",ylab="f",main="Histogram")
boxplot(Age,xlab="hello",ylab="f",main="Boxplot")
#
x<-c(5,10,11,15,20,25,30,35)
x
mean(x)
sd(x)
plot(x)
hist(x)
