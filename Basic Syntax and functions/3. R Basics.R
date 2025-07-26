  
# Commands

## Exonential

x=c(2,5,3,4,5,3,2,5,2,3,5,8,6,0,6)

ex=exp(x)

sqrt(ex)

min(sqrt(ex))


##########################################################

###Sort Vector

t=c(12,34,76,23,54,54,1:20)
t

sort(t)  ### By default Accending order

# sd=sort(x,T)		decending
# sa=sort(x,F)		Ascending
# sa=sort(x)		Ascending

sd=sort(t,T)
sd
sa=sort(t,F)
sa

sort(t)

##########################################################

### Unique

t=c(12,34,76,23,54,54,1:20)
t

unique(t)			#### combine the same digits

A=c(25,25,25,100,100,125,90)

unique(A)

unique(rep(20,5))

##########################################################



### Regular Sequence ------------ By

### 50----500			h=2, 10, 7, 11, 50
###   seq( Lower, Upper, by)

seq(10,500,11)

seq(10,20)		# by default interval is 10

sq=seq(0, 200, by=20)
sq

sq1=seq(-5,5, by=.2)
sq1

length(sq1)

##########################################################


### Regular Sequence ------------ length

### 50----500		
###   seq( Lower, Upper, length)

seq(10,500,length=10)

seq(10,20)		# by default interval is 10

sq=seq(0, 200, length=20)
sq

sq1=seq(-5,5, length=10)
sq1

length(sq1)

##########################################################


########    Replicate of an Object

x3=c(2,5,7)
x3
R1=rep(x3, times=5)
R2=rep(x3, each=5)

R1
R2

rep(x3,2)		             #### by default 1 times


##########################################################

#### Logical vectors


####   TRUE FALSE  NA


###			<   >  	<=	>=	== 	!=


#########################################################


xx=c(5,10,20)
xx

any(xx==10)
all(xx==10)
which(xx==10)


#########################################################


x=c(1:10)

x1=x>7

x2=x==5

x1
x2

any(x>10)
any(x>=10)

any(x<3)
any(x<=1)

any (x!=10)
all (x!=10)

all(x==10)

which(x==10)

w1=which(x>6)
w1

w2=which(4*x>6)
w2

#######################################################

#### Missing Values


x=c(1:10,NA)
x

x[is.na(x)]=5
x

length(x)

m=mean(1:10)
m

x[is.na(x)]=m
x

#######################################################

y=c(3,NA,5,20,NA)
y

y[is.na(y)]=mean(1:10)
y

length(y)

######################################################

## Assignment

x=c(3,7,10,NA, 11)
n=length(x)
sum(x)/n-1
sum(x,na.rm=TRUE)/n-1

######################################################

### Character verctors


y=c("a","b","c","d") 
y

Names=c("Bilal","Hamid","Sana","Asma","Anniee","Ali","Aun","Ejaz")

class(Names)
mode(Names)

######################################################

#Index Vectors

z=c(5,10,15,20,25,30); 

zind=z[1:3]
zind

zz=z[5]
zz

z1=seq(5, 30, by=5); 
z1

wz1=which(z1 < 20)
wz1

zind=z1[wz1]
zind

######################################################

###Matrices

#matrix(x, nrows=2) 			by default column wise
#matrix(x, nrows=2, byrow=T) 		row wise


x=c(17,29,81,37,55,31,22,27)
length(x)
t(x)

m1=matrix(x, nrow=2)            # be default column wise

m2=matrix(x, ncol=2)

m1;m2


m3=matrix(x, nrow=2, byrow=T)            # be default column wise

m4=matrix(x, ncol=2, byrow=F)

m3;m4



A=matrix(1:16,nrow=8)
B=matrix(1:16,ncol=2)

A
B
x=c(4,7,2,9,0,2,4,6,3,3,5,1,6,7,4)

xm1=matrix(x, nrow=3)
xm1

xm2=matrix(x, ncol=5) 
xm2

xm3=matrix(x, nrow=3, byrow=T)
xm3


#### Operations


###Particular Rows or Columns
###r=xm[rownumber, ]
###c=xm[, columnnumber]

r=xm[3,]
r

c=xm[,2]
c

c=xm[,c(1,4)]
c

c=xm[,3:5]
c


v=xm[2,4]
v

t2=sum(A[3,])
t2

t2=mean(A[,2])
t2

A[,2]

(A[3,2])




######################################################

sample


X=c(1:500)

s=sample(X)
s
length(s)

help(sample)
?sample

s=sample(x,10)		#By default WOR
s


s1=sample(x,10, replace=T)		#By default WOR
s1

s1=sample(lower:upper, no, replace=TRUE)		#By default WOR
s1

s2=sample(1:10, 20, replace=FALSE)		#By default WOR
s2

#######################################################################

data()


######################################################

#Random Number Generations 



y=rnorm(100)
boxplot(y, col=2)

density(rlnorm(100,0,1))


probplot(y)

plot(density(rlnorm(100,0,1)))