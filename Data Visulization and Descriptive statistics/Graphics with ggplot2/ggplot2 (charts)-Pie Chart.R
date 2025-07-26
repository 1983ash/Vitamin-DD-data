library(stats)
library(ggplot2)
library(dplyr)
#Constructing a pie chart
#create data frame
data <- data.frame(category = c('A', 'B', 'C', 'D'),
                   amount = c(25, 40, 27, 8))

#create pie chart
ggplot(data, aes(x="", y=amount, fill=category)) +
  geom_bar(stat="identity", width=1) +
  coord_polar("y", start=0)
#png(filename="left1.png")#to download an image in png format.


# Adding Percentages and Label --------------------------------------------

data <- data %>%
  mutate(percentage = (amount / sum(amount)) * 100)

ggplot(data, aes(x = "", y = percentage, fill = category)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y", start = 0) +
  geom_text(aes(label = paste0(round(percentage, 1), "%")), position = position_stack(vjust = 0.5)) +
  labs(x = NULL, y = NULL, fill = NULL) +
  theme_void()

#png(filename="left.png")
#dev.off()

# Another Example-Pie Chart -----------------------------------------------

# Example Data
data <- data.frame(
  category = c("A", "B", "C"),
  amount = c(40, 30, 30)
)

# Calculate Percentages
data <- data %>%
  mutate(percentage = (amount / sum(amount)) * 100)

# Plot
ggplot(data, aes(x = "", y = percentage, fill = category)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y", start = 0) +
  geom_text(aes(label = paste0(round(percentage, 1), "%")), position = position_stack(vjust = 0.5)) +
  labs(x = NULL, y = NULL, fill = "Category") +
  theme_void()


#Example 2: Scatter plot

# Create the scatter plot
scatter1 <- Big_Mac %>% 
  ggplot(aes(NHW, BMP )) +
  geom_point() +
  geom_smooth(method = lm, se = FALSE) +
  labs(title = "NHW Vs BMP",
       x = "Big Mac Price",
       y = "Net Hourly Wage")

# Display the scatter plot
scatter1
cor(Big_Mac$NHW,Big_Mac$BMP)

# Fitting Simple Linear Regression between BMP & NHW
lm.r=lm(formula=NHW~BMP,data=Big_Mac)
#Summary of the model
summary(lm.r)

lm.r=lm(formula=VALUE~AGE+KMS,data=data1)
#Summary of the model
summary(lm.r)

