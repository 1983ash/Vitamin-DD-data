#There	are	occasions	when	we	have	only	a	sense	of	the	function	we	want	to	use.	In	that	case	we	can
#look	up	the	function	by	using	part	of	the	name	with	apropos.

apropos("")


#Descriptive statistics by using simple R functions
library(readxl)
ExcelExample <- read_excel("~/R-Workshop/ExcelExample.xlsx",sheet = 1)
View(Tomato)

class(ExcelExample)
summary(ExcelExample)
mean(ExcelExample$Price)
mean(ExcelExample$Price,na.rm = TRUE)
sd(ExcelExample$Price)
min(ExcelExample$Price)
max(ExcelExample$Price)
median(ExcelExample$Price)
quantile(ExcelExample$Price,na.rm=TRUE)
quantile(ExcelExample$Price,0.25)
unique(ExcelExample$Price)
sort(ExcelExample$Price,decreasing = FALSE)

library(moments)
skewness(ExcelExample$Price,na.rm=TRUE)
kurtosis(ExcelExample$Price,na.rm = TRUE)


#define function that calculates mode
x<-ExcelExample$Price
find_mode <- function(x) {
  u <- unique(x)
  tab <- tabulate(match(x, u))
  u[tab == max(tab)]
}
find_mode(x)


install.packages("psych")
library(psych)
#create summary table
describe(ExcelExample$Price)

#create summary table, grouped by 'team' variable
describeBy(ExcelExample, group=ExcelExample$Source, fast=FALSE)  #fast=TRUE represents only common descriptives
