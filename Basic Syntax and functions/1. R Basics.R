# Basic Syntax ---------------------------------------------------------
"Hello, World!"

# First Section -----------------------------------------------------------

print(4)
# 1. Basic Syntax ---------------------------------------------------------
print("HELLO WORLD 123")
#Hello, World!      #comments
# 4 simple syntax     
1+1           #Addition
2*3           #Product 
8/4           #Division
5-3            #subtraction
tan(3)       #trigonometric function
log(4)      #log of a value
exp(4)       #exponential of a value
abs(-4)      #absolute value
log(5)      #what's wrong with it?
1+1;2-1;3*2;1/2;
#all packages
install.packages()
#To view Available libraries
library()

#get working directory
getwd()
dir<-"C:\\Users\\DR.Ayesha\\Documents"
#set working directory
setwd(dir)
getwd()
#Data Types
print("abc")       #character
print(5)           #Integer
print(5L)          #converting to the integer
class(print(5L))
print(c(10.1,15))    #Numeric
print(TRUE)     #Logical

print(2+3i)     #complex

print(charToRaw("hello"))  #Raw (converts each character to an ASCII value)

#class of a object
class("Hello, World!")   #data type
class(5)
class(2+3i)

# other function to see structure of a data or object
attributes()
str() # for data frame 


#Data Structure (Vector,Matrices,list,array,data frames, factors)
# Create a vector.
c('black','orange',"purple","red")
color <- c('black','orange',"purple","red")
print(color)
length(color)
# Get the class of the vector.
class(color)
y<-5
y
x<-y+1
x
#sequence from 5 to 20
5:15
z<-2:15;print(z)

t<-seq(5,20);t

v<-5.5:12.5;print(v)
x1<-seq(2,6,by=0.05);print(x1)
length(x1)


#Indexing 
x[2];x1[2]    #Access 2nd element in x and x1
x[-2];x1[-2]  #Exclude 2nd element in x and x1
x[3]=14.6;x    #Replace 3rd item in x
x1[c(2,3)]=c(10,100);x1
A=x+x1;A
B=x-x1;B
x+5
x1/2
x[x<5];x[x>=10];x[x<1]  #Access elements from x

data<-rep(c(2,4,6),times=3)
data

data<-rep(c(2,4,6),each=3)
data

data<-rep(seq(1,3,0.5),times=2)
data
# Create a list.
ls()  #to view all the variables already created in workplace.

a=c(1,2,3)

a1 <- list(a,c("a","b","c"), 21.3,"sin")
class(a1)
length(a1)
df<-as.data.frame(a1) #data frame 
df
colnames(df)
names(df)[1:4]<-c("item1", "item2", "item3", "item4") #rename columns
df
mean(df$item3)
class(df)
str(df)
dim(df)
# Print the list.
print(a1)

# Defining a matrix -------------------------------------------------------
x1=c(9,1,2,3,4,5,6,7,8)
x1

y1<-matrix(x1,3,3) #create a 3 X 3 matrix
y1
dim(y1)
class(y1)
#x1=(1,2,3,4,5)
#x1

A=matrix(x,nrow=3,ncol=3);print(A)

colsums(A)
t(A)
==
# Array -------------------------------------------------------------------

C=array(c(1:12),dim=c(2,3,2))
C
C[,,2]
C[,3,1]
C[2,3,2]



#install.packages("dplyr")
library(dplyr)
dplyr::glimpse(filename)  #Exploring data by using dplyr package

