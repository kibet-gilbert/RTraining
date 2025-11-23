2
2+2
#comment
3+  4
10 -> x
3 + 4 -> y
c(4,8,2,9,'jack','peter','john') -> b
b
getwd()
mydata = read.table(file="fev_dataset.txt")
View(mydata)

setwd("~/EANBiT/")
getwd()

mydata = read.table(file="fev_dataset.txt", header = TRUE)
View(mydata)

is.vector(mydata)
is.data.frame(mydata)
typeof(mydata)
class(mydata)
dim(mydata)
head(mydata)
head(mydata,10)
mydata[4,2]
mydata[9,]
mydata[,2]
mydata[4,"FEV"]
mydata[4:8,"Age"]
mydata[4:8, c("Age","FEV")]
summary(mydata)
plot(mydata)
mydata$FEV
plot(x=mydata$Age, y=mydata$Ht)
hist(mydata$Age)
hist(mydata$Age, main = "Happy with my first plot", xlab = "Age of participant")
