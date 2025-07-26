
#correlation Analysis
library(readxl)

dat<-Big_MAc
summary(Big_MAc)
cor(Big_MAc,method="pearson")
cor.test(Big_MAc$BMP,Big_MAc$NHW)
scatter.smooth(Big_MAc)
plot(Big_MAc, main="Scatter Plot")


#Regression Analysis

data_1 <- lm(NHW ~ BMP, data = dat, na.action = na.exclude)
summary(data_1)

#Correlation using tidyverse 

#Load required packages:
  
  #tidyverse for data manipulation and visualization
  #ggpubr: creates easily a publication ready-plot
library(tidyverse)
library(ggpubr)
theme_set(theme_pubr())

devtools::install_github("kassambara/datarium")
data("marketing", package = "datarium")
head(marketing, 4)

ggplot(marketing, aes(x = youtube, y = sales)) +
  geom_point() 

cor(marketing$sales, marketing$youtube)

# Simple linear Regression
model <- lm(sales ~ youtube, data = marketing)
model

# Visualization 
ggplot(marketing, aes(youtube, sales)) +
  geom_point() +
  stat_smooth(method = lm)
# Summary
summary(model)
# Get the model residuals
model_residuals = model$residuals

# Plot the result
hist(model_residuals)

# Plot the residuals
qqnorm(model_residuals)
# Plot the Q-Q line
qqline(model_residuals)

# Multiple Regression Analysis using tidyverse package

#We want to build a model for estimating sales based on the advertising budget invested in youtube, facebook and newspaper, as follow:
  
#  sales = b0 + b1*you tube + b2*facebook + b3*newspaper

model <- lm(sales ~ youtube + facebook + newspaper, data = marketing)
summary(model)

summary(model)$coefficient

#Removing insignificant variable from the model
model  <- lm(sales ~ youtube + facebook, data = marketing)
summary(model)
#Confidence interval
confint(model)
#To compute multiple regression using all of the predictors in the data set, simply type this:
model <- lm(sales ~., data = marketing)

#If you want to perform the regression using all of the variables except one, say newspaper, type this:
model <- lm(sales ~. -newspaper, data = marketing)

#alternatively
model1 <- update(model,  ~. -newspaper)

