# Install packages
install.packages("psych")
install.packages("lavaan")
#install.packages("ggplot2")
install.packages("readxl")
install.packages("semPlot")
#install.packages("MBESS")

# Load packages
library(psych)
library(lavaan)
#library(ggplot2)
library(readxl)
library(semPlot)
#library(lpSolve)
#library(MBESS)
#(If your data set is in Excel .xlsx Format)
# Import the dataset
data <- read_excel("C:\\Users\\DR.Ayesha\\Documents\\R-Workshop\\Reliability and mediation analysis\\mediation_dataset.xlsx")

#Explore dataset
head(data)


#If your dataset is an Excel .csv file, use the following syntax:
# Import dataset
#data <- read.csv("path/to/your/dataset.csv")

# Explore dataset
#head(data)

# Descriptive statistics
summary(data)

# Correlations
correlations <- cor(data)
list(correlations,summary(data)) #to print multiple results in a single place


mediation_model <-"
  # Direct effects
  workplace_motivation ~ a * job_satisfaction
  job_performance ~ c * job_satisfaction + b * workplace_motivation

  # Indirect effect (a * b)
  indirect := a * b

  # Total effect (c + indirect)
  total := c + indirect"
# 5 and 6: Estimate the Mediation Model and interpret the results
# Estimate the mediation model
mediation_results <- sem(mediation_model, data = data)


# Summarize the results
summary(mediation_results, standardized = TRUE, fit.measures = TRUE,rsquare=TRUE)


# Plot the mediation diagram with path estimates
semPaths(mediation_results, whatLabels = "est", style = "lisrel", intercepts = FALSE)



# Load the necessary libraries
library(ggplot2)

path_data <- data.frame(
  Path = c("Direct effects", "Indirect effect", "Total effect"),
  Coefficient = c(1.218,0.516,0.727)
)
# Create a bar plot to visualize the path coefficients
ggplot(path_data, aes(x = path, y = coefficient, fill = path)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  geom_text(aes(label = round(coefficient, 3)), vjust = -0.3, size = 4) +
  theme_minimal() +
  theme(legend.position = "none") +
  ylab("Coefficient") +
  xlab("Path") +
  ggtitle("Mediation Analysis Results")
