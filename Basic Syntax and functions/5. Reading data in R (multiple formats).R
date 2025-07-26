
setwd("directory name")    #will set the current working directory to the location of the data
getwd()                     #will print out the current directory
#(csv,xlxs or text file)


#Reading a file in a table format

#for SPSS files
#install.package("foreign")
library(foreign)
df<-read.spss("path",to.data.frame=TRUE)

#R program to read a file in table format
#using read.table("basic.csv")


#read.csv() is used for reading "comma sperated value" files (.csv)
#using read.csv()
#mydata=read.csv("basic.csv")

#read.csv2() will give a raw output with commas

#Download csv file
library(data.table)
housing <- data.table::fread("https://d396qusza40orc.cloudfront.net/getdata%2Fdata%2Fss06hid.csv")
housing
head(housing)
names(housing)
ncol(housing)
# VAL attribute says how much property is worth, .N is the number of rows
# VAL == 24 means more than $1,000,000
housing[VAL == 24, .N]


#download and read excel file
install.packages("curl")
library(xlsx)
fileUrl <- "http://d396qusza40orc.cloudfront.net/getdata%2Fdata%2FDATA.gov_NGAP.xlsx"
download.file(fileUrl, destfile = paste0(getwd(), '/getdata%2Fdata%2FDATA.gov_NGAP.xlsx'), method = "curl")

dat <- xlsx::read.xlsx(file = "getdata%2Fdata%2FDATA.gov_NGAP.xlsx", sheetIndex = 1, rowIndex = 18:23, colIndex = 7:15)
sum(dat$Zip*dat$Ext,na.rm=T)

dat
#Download XML files
install.packages("XML")
library("XML")
fileURL<-"https://d396qusza40orc.cloudfront.net/getdata%2Fdata%2Frestaurants.xml"
doc <- XML::xmlTreeParse(sub("s", "", fileURL), useInternal = TRUE)
rootNode <- XML::xmlRoot(doc)

zipcodes <- XML::xpathSApply(rootNode, "//zipcode", XML::xmlValue)
xmlZipcodeDT <- data.table::data.table(zipcode = zipcodes)
xmlZipcodeDT[zipcode == "21231", .N]


DT <- data.table::fread("https://d396qusza40orc.cloudfront.net/getdata%2Fdata%2Fss06pid.csv")
head(DT)




# Writing file in Excel format --------------------------------------------

# Quick Examples

# Using openxlsx package
library(openxlsx)
write.xlsx(df, '/Users/admin/new_file.xlsx')

# write.xlsx() Example using colNames
write.xlsx(df,'/Users/admin/new_file.xlsx',colNames = TRUE)

#using xlsx package
install.packages("xlsx")
write.xlsx(df, '/Users/admin/new_file.xlsx')

# Write.xlsx() Example with sheetName
write.xlsx(df,'/Users/admin/new_file.xlsx', sheetName="Sheet1")

#Explore file.choose()
#df<-read.spss(file.choose(),use.value.labels=FALSE)

#For stata and SAS
#read.dta("path",convert.factors=FALSE)
#read.xport("path")

