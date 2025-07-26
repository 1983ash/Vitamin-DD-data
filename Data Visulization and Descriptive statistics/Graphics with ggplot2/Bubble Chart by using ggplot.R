
# Bubble Chart by using ggplot2------------------------------------------------------------
#A bubble plot is a scatterplot where a third dimension is added:
#the value of an additional numeric variable is represented through the size of the dots
# install.packages("ggplot2")
#library(ggplot2)

#ggplot(df, aes(x = x, y = y, size = size)) +
 # geom_point()


#load ggplot library
library(ggplot2)
#Generate a data frame
countries = c('India', 'Usa', 'Canada', 
              'Malaysia', 'Japan')
apples = c(1000, 3000, 2500, 6500, 5000)
mangoes = c(100, 200, 300, 450, 600)
left_fruits = c(10, 20, 30, 40, 50)
df = data.frame(countries, apples, mangoes, 
                left_fruits)


# Create a bubble chart
ggplot(df,aes(x=apples,y=mangoes,size=left_fruits,color=countries))+
  geom_point(alpha=0.5,color="green")+
  scale_size_continuous(range=c(2,16))+
  labs(
    title="Basic Bubble Chart",
    x="Apples",
    y="Mangoes",
    size="left Fruits")+
  theme_minimal()
  



# By Using Excel data -----------------------------------------------------
#load library ggplot2 and readxl
library(readxl)
library(ggplot2)
Bubble_Chart <- read_excel("C:\\Users\\DR.Ayesha\\Documents\\R-Workshop\\Data Visulization and Descriptive statistics\\Graphics with ggplot2\\data2.xlsx")
data1<-data.frame(Bubble_Chart)
head(data1)
colnames(data1)  #to view the names of columns of a data set


# Create a bubble chart
ggplot(data1,aes(x=COST,y=PROFIT,size=PROBABILITY.OF.SUCCESS,color=PROJECT.NAME))+
  geom_point()+ geom_text( aes(label=PROJECT.NAME))+ 
  scale_size(range=c(2,10))+
  labs(
    title="Basic Bubble Chart",
    x="X-Axis",
    y="y-Axis"
    )+
  theme_classic()



 # Another Example
# Libraries
library(ggplot2)
library(dplyr)

# The dataset is provided in the gapminder library
library(gapminder)
data <- gapminder %>% filter(year=="2007") %>% dplyr::select(-year)

# Most basic bubble plot
data %>%
  arrange(desc(pop)) %>%
  mutate(country = factor(country, country)) %>%
  ggplot(aes(x=gdpPercap, y=lifeExp, size = pop)) +
  geom_point(alpha=0.5) +
  scale_size(range = c(.1, 24), name="Population (M)")


