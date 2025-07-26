library(dplyr)
#url contains the data set
url <- "http://www.uk.sagepub.com/dsur/study/DSUR%20Data%20Files/Chapter%2017/raq.dat"
dat <- read.table(url, header = TRUE)

tbl_df(dat)

computerFear <- select(dat, 6, 7, 10, 13, 14, 15, 18) #each number refers to the column
statsFear <- select(dat, 1, 3, 4, 5, 12, 16, 20, 21)
mathsFear <- select(dat, 8, 11, 17)
peerFear <- select(dat, 2, 9, 19, 22, 23)

library(psych)
psych::alpha
alpha(statsFear, keys = c(1, -1, 1, 1, 1, 1, 1, 1)) #Q03, which is item 2 in the statsFear subscale is reverse-scored
alpha(computerFear)
alpha(mathsFear)
alpha(peerFear)


# Compute scale for V1
cf<-dat$computerFear <- rowMeans(dat[, c(6, 7, 10, 13, 14, 15, 18)], na.rm = TRUE)
# Compute scale for V2
sf<-dat$computerFear <- rowMeans(dat[, c(1, 3, 4, 5, 12, 16, 20, 21)], na.rm = TRUE)
#Exercise
#compute scale for other two variables


model=lm(cf~sf)
summary(model)
# Compute scale for Variable
#your_data$V2_Scale <- rowMeans(your_data[, c("Item1_V2", "Item2_V2", "Item3_V2", "Item4_V2", "Item5_V2", "Item6_V2")], na.rm = TRUE)

