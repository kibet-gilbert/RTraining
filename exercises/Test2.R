setwd("~/EANBiT")
getwd()

mydata = read.table(file="fev_dataset.txt", header = TRUE)
View(mydata)
mydata$Ht[2:5]
mydata$Gender == 1 -> mask_of_length_645
View(mask_of_length_645)
mydata$Ht[mask_of_length_645]
length(mydata) # returns 5 (columns)
dim(mydata) # Returns 654 5 (rows vs columns)
mydata[c("Age", "Ht")]
str(mydata)
attach(mydata)
plot(Age,Ht)
boxplot(Ht)
boxplot(Age)
boxplot(Age[Age<18])
hist(Age[Age<18])
qqnorm(Age[Age<18])
qqline(Age[Age<18])
shapiro.test(Age)
boxplot(FEV)
hist(FEV)
qqnorm(FEV)
qqline(FEV)
shapiro.test(FEV)
