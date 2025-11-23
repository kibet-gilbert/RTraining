## Initializing and loading data
# Check/set path/location/folder
getwd()
#setwd(~/EANBiT) # command for Ubuntu to set working directory to /home/kibet/EANBiT)

library("MASS", lib.loc="~/R/x86_64-pc-linux-gnu-library/4.5") # load package MASS
data(chem) # loads specified data set chem. part of MASS package.
chem # prints data set chem

# Data exploration
# Data type
str(chem) #returns a summary
typeof(chem) # returns double: identify the type of data
class(chem) # returns numeric

# Minimum and maximum
min(chem)
max(chem)
# Range - returns: min() and max()
range(chem) 

# Distribution using graphics: histogram, qqplot AND outliers using boxplots
# Parameters: Position parameters; mean/median, Dispersion ; standard deviation and quantiles.
# HISTOGRAMS: use to assess the symmetry of distribution.
hist(chem)

# Central Tendencies
mean(chem)
median(chem)
# base R does not have mode() for the statistical mode.
# Work around
get_mode <- function(v) {
  ux <- unique(v)
  ux[which.max(tabulate(match(v, ux)))]
  }
get_mode(chem)

#OUTLIERS: use boxplot to check for outliers.
boxplot(chem) # box and whiskers and outliers (extreme values or abnormal)
# median, quantiles (1st,2nd(median),3rd).
summary(chem) # Returns min, 1st qu., median, mean, 3rd qu. and max.

# Interquartile range: IQR = Q3 - Q1
IQR(chem)
# Outliers (IQR)
Q1 <- quantile(x, 0.25) # 25th percentile: 25% of data is below this value
Q3 <- quantile(x, 0.75) # 75th percentile: 75% of data is below this value
IQRv <- IQR(x) # IQR = Q3 - Q1: the spread of the middle 50% of the data
lower <- Q1 - 1.5*IQRv # lower fences: outliers below it
upper <- Q3 + 1.5*IQRv # upper fences: outliers above it
x[x > lower | x < upper] # Inside fences: values are considered “normal”
x[x < lower | x > upper] # Outside fences: unusually far, considered outliers

# Excluding outliers.
chem1 <- chem[chem<5] # Excludes those valules more than 5 and saves the remaining in new file chem1
chem1

# Alternatively identify those more than 5
which(chem>5) # identify the posistions of those values more than 5
chem1 <- chem[-c(13,17)] # excludes values in position 13 n 17 (R counts from 1)
hist(chem1)
boxplot(chem1)

#EXAMPLE 2
library("MASS", lib.loc="~/R/x86_64-pc-linux-gnu-library/4.5") #Loads the MASS package
str(birthwt) # prints out the birthwt data set
typeof(birthwt) # returns list
class(birthwt) # Returns data.frame.
dim(birthwt) # Returns 189 rows vs 10 columns
hist(birthwt$bwt) # develops a histogram of bwt column of birthwt dataset.

#Alternatively use attach fuction.
attach(birthwt) # ensure that you have a direct access of the particular data file (birthwt)
hist(bwt)
boxplot(bwt) # An outlier with < 1000
which(bwt<1000) # identify the position of bwt values less than 1000
bwt1<-bwt[bwt>1000]
boxplot(bwt1) #Develops a boxplot of values of bwt less than 1000
summary(bwt)

# standard deviation (SD) vs Varience (S).
# SD useful as it has same units as data. S not useful as it is squared.
sd(bwt) # sd is comparable to mean or sometimes median.
var(bwt) # varience (s)
mean(bwt)
# mean +_ sd.
# Varience: var(bwt)) = sd(bwt)**2 = 729.2143**2

## TESTING HYPOTHESES using R. USE P-VALUE.
# p-value less < 0.05 : Reject H0: Null Hypthesis

# STANDARD DISTRIBUTION (normal distribution) : standard distribution hypothesis.
# Graphical method uses qqplot (qqnorm and qqline)
# Testing method: shapiro.test()  : uses sharpiro-wilks normality tst.
qqnorm(bwt) # develops a qqplot
qqline(bwt) # develops a qqplot with a line.variable that fits along the line is normally distributed.

## Shapiro test.
shapiro.test(bwt) 
# calculates and prints out the p-value and w 
# p-value = 0.4353 : Fail to reject H0 - data normally distributed.
# H0: The variable is normally distributed (only one type of normal distribution).
# Reject H0 if p-value is < 0.05

#Example 2.
# To analyse a variable, start with the basic to understand its out-look before advanced analysis.
hist(lwt) # Histogram
boxplot(lwt) # Boxplot
sd(lwt) # Standard Deviation
mean(lwt)
median(lwt)
qqnorm(lwt)
qqline(lwt)
shapiro.test(lwt)
# p-value < 0.05 : Reject H0; Means lwt is not normally distributed.

# age
hist(age)
boxplot(age)
sd(age)
qqnorm(age)
qqline(age)
shapiro.test(age) 
# p-value < 0.05 : Reject H0; variable is not normally distributed.

# PARAMETRIC VS NON-PARAMETRIC METHODS FOR TESTING THE SD.

# Parametric tests: such as t-tests, F-test, pearson correlation and ANOVA,
## assume the underlying source population(s) to be normally distributed.
## they generally assume that one's measures derive from an equal-interval scale.

# Non-parametric test is one that makes no such assumptions.
## Is essentially a null category, since virtually all statistical tests assume one thing or another about the properties of the source population(s)
## Examples of non-parametric tests: 
### various forms of chi-square tests,
### the Fisher Exact Probability test,
### the Mann-Whitney Test,
### the Wilcoxon Signed-Rank Test,
### the Kruskal-Wallis Test,
### and the Friedman Test

# If the variable is not normally distributed at its original state try the following in order:
## A) log()
## B) sqrt()
## C) 1/ (inverse).
shapiro.test(log(age)) # tests if the log of age is normally distributed. It is:p-value = 0.09464 -> Normal.
shapiro.test(log(lwt)) # it is not -> Not normal.
shapiro.test(sqrt(lwt)) # tests if the square root of lwt is normal -> Not normal.
shapiro.test(1/lwt) # tests if the inverse is normally distributed. it is:p-value = 0.3675
lwt1<-1/lwt

# All THE ABOVE ARE DESCRIPTIVE STATISTICS.

# Another way of checking for normal distribution is by comparing the median and mean.
# If they are close then it is POSSIBLE the distribution is normal.

# COEFFICIENT OF VARIANCE (cv).
# sd/mean * 100 (%)
# CV > 100% → very high variation; sampling or process may be unreliable
# CV 50–100% → wide variation
# CV 10–50% → acceptable
# CV < 10% → very stable data
cvbwt=100*sd(bwt)/mean(bwt) # creates a variable cvbwt whose value is cv of bwt.
cvage=100*sd(age)/mean(age)
cvlwt=100*sd(lwt)/mean(lwt)
print(c(cvbwt,cvage,cvlwt))
# prints out cvof bwt, age and lwt.

# Mean Absolute Deviation (MAD)
# Average of absolute distances from the mean (or median)
boxplot(lwt)
sd(lwt)
mad(lwt) # measures spread using the median
mean(abs(lwt - mean(lwt))) # measures spread using the mean
boxplot(lwt1)
sd(lwt1)
mad(lwt1) # measures spread using the median
mean(abs(lwt1 - mean(lwt1))) # measures spread using the mean

# shape
library(moments)
hist(lwt, probability=TRUE, main="lwt with Normal Curve", col="lightblue")
curve(dnorm(x, mean=mean(lwt), sd=sd(lwt)), add=TRUE, col="red", lwd=2)
skewness(lwt) # 1.390855
# Right-skewed: most newborn weights are lower, but a few are very high.
kurtosis(lwt) # 5.309181
# Leptokurtic: the distribution has heavy tails → more extreme values than normal.

# lwt1 - inverse transformed normal data
hist(lwt1, probability=TRUE, main="lwt1 with Normal Curve", col="lightgreen")
curve(dnorm(x, mean=mean(lwt1), sd=sd(lwt1)), add=TRUE, col="red", lwd=2)
skewness(lwt1) # -0.1045138
# Nearly symmetric: the inverse transformation reduced skewness.
kurtosis(lwt1) # 2.893328
# Nearly normal (mesokurtic): tails are closer to normal.

# VARIABLES: QUANTITATIVE AND QUALITATIVE.
# COMPARING QUANTITATIVE VARIABLES.
str(birthwt)
plot(lwt,bwt)
# plots a scatter plot of lwt(x) vs bwt(y)
abline(lm(bwt~lwt))
# draws a line through; No clear evidence of any relationship. But double check with correlation.
# offers a simple visual assessment for the correlation.
# lm = linear model.

# correlation coefficience: 
#-----(i) pearson coefficient for normality (parametric)
#-----(ii) spearman for non-normality (non-parametric).

# CORRELATION.
# Measured using correlation coefficient. Assessed in the following steps (simple to complex) 
#1. plot function : important to determine the kind of relationship; LINEAR, exponential, quadruble.
#2. correlation function 
#3. correlation test
#3. abline

# correlation function using pearson correlation coefficient (default).
cor(lwt,bwt)
# RETURNS only the cor value. Not so useful.

cor.test(lwt,bwt)
# p-value = 0.0105 ; reject H0.
# H0: No correlation. (different types of correlation)
# returns correlation coefficient and p-value of that corelation.
# p-value < 0.05 : reject null hypothesis (means there is correlation)
# p-value >= 0.05 : Failed to reject null hypothesis.

cor.test(1/lwt,bwt) # p-value = 0.002448
# Not very strong correlation. 
# But significant p-value for null hypothesis.

cor.test(lwt,bwt, method ="spearman")
# Returns spearman's rank correlation  and its p-value.

plot(age,bwt)
abline(lm(bwt~age))
cor(age,bwt)
cor.test(age,bwt) #p-value = 0.2165
cor.test(log(age),bwt) # p-value = 0.3523
cor.test(age,bwt, method = "spearman") # p-value = 0.4026 #rho 0.2488882 

# if correlation is significant rho <= 0.20 weak correlation # r(rho)
# if 0.2 < rho <= 0.5 medium
# if 0.5 <= r < 0.7 high
# if r>= 0.7 very strong.

plot(lwt,bwt) # plots points on a graph
abline(lm(bwt~lwt)) # adds a line that estimates the linear relationship. lm(linear model)
# y=a+bk. Note : lm(y~x) order is very important.
# a horizontal line is a very relationship. the more vertical it is the stronger the relationship.
# How to change the features of the plot.
plot(lwt,bwt,pch=10) # point character, 2 (triangles), 10(circles with + sign).
plot(lwt,bwt,pch=10, col="red",cex=1.1) # col (colour), cex=0.9 (size)

#QUALITATIVE VARIABLE.
# For Qualitative variables we look at association not correlation.
str(birthwt)

# Binary variable (1 or 0) <.....VS....> categorical variable (1 or 2)
# contigency table or cross table can be generated from Qualitative data.
# It is a type of table in a matrix format that displays the (multivariate) frequency distribution of the variables.
table(low,smoke)
# Returns a cross table. From which we can test the hypothesis

## Test ASSOCIATION - Using: Chi-square test or Fisher test
### H0 : Two Variables are independent.
### H1: The two variables are associated.

## Chi-square Test:
# H0 : No association. p-value < 0.05 : Reject, meaning there is association.
chisq.test(low,smoke) 
# Pearson's Chi-squared test with Yates' continuity correction.
# Returns X-squared value and p-value
# reject H0, association signifigant.

chisq.test(low,race) # p-value = 0.08189 - fail to reject H0
chisq.test(low,ui) # p-value = 0.03546 - reject H0, significant association.
chisq.test(low,ht) # p-value = 0.07625 - fail to reject H0
# Warning message: In chisq.test(low, ht) : Chi-squared approximation may be incorrect
# Reason: it doesn't meet one of the requirements, (expected count <= 5)
table(low,ht)

# Not recommended to use Chi-square when:
# 1. observations made are less than 20. (recorded instances)
# 2. if expected counts are <= 5 in any cell of the contingency table. (You need the contingency table)
# used in GWAS (Genome Wide Association Test.)

## Fisher's Exact Test
# If either is true use: Fisher's Exact Test for Count Data.
# H0 : No association. p-value < 0.05 : Reject, meaning there is association.
# Odds ratio is a value between 0 and infinity. gives a measure of association.
fisher.test(low,ht)
# p-value = 0.05161 - fail to reject H0, No significant association.
# we check since it failed chisq.test : no association.

#Another dataset.
cabbages # Returns a table
typeof(cabbages) # Returns list
class(cabbages) # Returns data.frame
dim(cabbages) # Returns 60 rows vs 4 columns. (Dimentions)
str(cabbages) 
attach(cabbages) # attaches a dataset so that it automatically works on it without any reference to it.

# Basic appearance.
par(mfrow=c(2,2))
# Instructs the R to return graphics in a table form of 2 by 2 designation.
boxplot(HeadWt) 
boxplot(VitC)
qqnorm(HeadWt)
qqline(HeadWt)
qqnorm(VitC)
qqline(VitC)

# Testing the SD
shapiro.test(HeadWt) # Reject the H0 : the variable is not normal
shapiro.test(log(HeadWt)) # Fail to reject H0
shapiro.test(VitC) # Fail to reject the H0 : the variable may have a normal distribution. Do further tests.
shapiro.test(log(VitC)) # Fail to reject the H0
shapiro.test(sqrt(VitC)) # Fail to reject the H0
shapiro.test(1/VitC) # Fail to reject the H0
cvHeadWt=100*sd(HeadWt)/mean(HeadWt) # 
cvVitC=100*sd(VitC)/mean(VitC)
print(c(cvHeadWt,cvVitC))
# The CV in both cases are 10 < cv < 50 : the variables are moderate.

# CORRELATION.
cor.test(log(HeadWt),VitC) # Pearson correlation test
# p-value = 6.877e-10 : reject H0
# cor = -0.6956425 : STRONG Negative correlation between log(Headwt) and VitC.
cor.test(HeadWt,VitC, method = "spearman") # Spearman correlation

coplot(VitC~HeadWt|Cult)
# Returns a plot conditional plot. A correlation plot of VitC and Headwt by Cult.

cor.test(HeadWt[Cult=="c39"],VitC[Cult=="c39"])
# Does correlation test exclusively for Cult "c39" Headwt and Vitc.

# Cult "c52" Headwt and Vitc.
cor.test(HeadWt[Cult=="c52"],VitC[Cult=="c52"])

# PRACTICE.
# INSTALLING data package : abd
install.packages("abd") # abd package installation command

# Activating the package.
# install.packages("abd") # installs package
library("abd")

# Basic analysis
str(HumanGeneLengths) # Returns data.frame':	20290 obs. of  1 variable
boxplot(HumanGeneLengths) # many outliers
boxplot(HumanGeneLengths[HumanGeneLengths<15000]) # boxplot for humangenelength values less than 15000 but still many outliers
boxplot(HumanGeneLengths[HumanGeneLengths<9000]) # still many outliers
hist(HumanGeneLengths$gene.length) # Data skewed to the right.
qqnorm(HumanGeneLengths$gene.length)
qqline(HumanGeneLengths$gene.length)
summary(HumanGeneLengths$gene.length)
# OUtputs the summary :  Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
ks.test(HumanGeneLengths$gene.length, "pnorm")
# One-sample Kolmogorov-Smirnov test. tests the distribution of a variable.
sd(HumanGeneLengths$gene.length)

# Aspirin data sets - qualitative
attach(Aspirin)
str(Aspirin)
# tests the association btw treatment and cancer in Aspirin data set.
table(treatment,cancer)
chisq.test(treatment,cancer)
# p-value = 0.8375 - fail to reject H0 - No association

# Beetles data sets
str(Beetles) # Returns data.frame':	19 obs. of  2 variables: horn.size and wing.mass
attach(Beetles) # make the Beetles data available for analysis.
summary(Beetles)
boxplot(horn.size) # 3 outliers
boxplot(wing.mass) # 1 outlier
which(wing.mass< -30)
# returns 1, the index of -30 value of wing.mass

str(Crickets)
# Returns data.frame':	41 obs. of  2 quantitative variables: sperm.viability and lysozyme

attach(Crickets)
plot(lysozyme,sperm.viability)
cor.test(lysozyme,sperm.viability)
abline(lm(sperm.viability~lysozyme))
cor.test(lysozyme,sperm.viability, methods="spearman")


# COMPARING QN<......>QL
library("MASS")
str(cabbages)
# returns data.frame':	60 obs. of  4 variables: 2 QN (Headwt and VitC) and 2 QL (Cult and Date)
# comparing Headwt(QN) and Cult(QL).....compare mean: H0: mean1(HeadWt1)  = Mean2(Headwt2)
attach(cabbages)
# check normality.
shapiro.test(HeadWt) #The variable lacks a normal distribution, p-value < 0.05
shapiro.test(VitC) # The variable is normally distibuted, p-value > 0.05

# Using student T-test. parametric test. Tests the relationship between a QN and QL variable.
# use the command tapply to calculate the various functions of individual groups.
tapply(HeadWt,Cult,mean) # tapply function applys the mean function for Headwt variable in different cult
# :tapply(vector, index, function)
tapply(HeadWt, Cult, var)
# before conducting a T-test it is important to establish that the variance S1 =S2,
# Use F-test to compare two variances
var.test(HeadWt~Cult)
# H0: variance(S1) != variance(S2)
# F = 0.883, p = 0.7397 → fail to reject H0 → variances are roughly equal.
# p-value > 0.05 so s1 != s2. An approximation T test will be conducted.

# Test whether the mean head weight differs between cultivars c39 and c52
t.test(HeadWt~Cult, var.equal=TRUE) 
# assumes if the S1 = S2;
# H0: mean(x1) != mean(x2)
# t.test p-value < 0.05 reject H0 (: no relationship), means There is a relationship between HeadWt and Cult.
# t.test p-value > 0.05 fail to reject H0:
# Parametric t-test works because variances are similar and sample size is moderate.

#The relation between VitC and Cult.
# check VitC for normality
shapiro.test(VitC) # The variable is normally distibuted

# do BirthWt bwt vs smoke.

# CONDITIONS FOR T-TEST: (i) normality (ii) equal variance (S) (iii) n > 30
# otherwise use non-parametric test, particularly if two conditions are not met
# but in case it is one not met use t-test and confirm with non-parametric test.
str(CichlidsGnRH)
# Returns data.frame':	11 obs. of  2 variables: one QL and one QN
# checking the for the relationship between territorial(QL) and GnRH.mRNA(QN).
boxplot(CichlidsGnRH$GnRH.mRNA) # start with basic to understand the variables.
# n = 11, (cann"nt use T-test) even checking normality is not efficient. thus go to parametric test directly.
wilcox.test(CichlidsGnRH$GnRH.mRNA~CichlidsGnRH$territorial)
# Always QN before QL(independent)
# H0 (: no relationship between QL n QN.), rejected ( true location shift is not equal to 0)

t.test(CichlidsGnRH$GnRH.mRNA~CichlidsGnRH$territorial)

# Calculating the required sample size (n) for a T-test. delta = mean.
power.t.test(delta = 1,sd=1,power = 0.8)
power.t.test(delta = 0.5,sd=1,power = 0.8)
power.t.test(delta = 0.25,sd=1,power = 0.8)
power.t.test(delta = 0.1,sd=1,power = 0.8)
# The smaller the difference you want to detect between the means(delta) the higher the sample size(n)

# PAIRED SAMPLES: before treatment and after treatment. comparing 2 QN variables.
# Interested in how the variable changes.
# H0: mean of difference is equal to 0.
str(Blackbirds)
attach(Blackbirds)
t.test(before,after, paired=TRUE)
# p-value > 0.05 : no significant difference in mean.

# COMPARING 3 OR MORE VARIABLES : ANOVA.
# H0: mean1 = mean2 = mean3
# H1: At least 2 are different.
# Global test: Fisher anova test.
# Variance of variabily in groups is = between groups + within group
str(cabbages)
attach(cabbages)
tapply(HeadWt,Date,mean)
tapply(HeadWt,Date,sd)
boxplot(HeadWt~Date)

#fisher test
aov(VitC~Date) # output is not clear, so store in an object e.g result.
result=aov(VitC~Date)
summary(result) # object, outputs useful information i.e p-value, but has more information within it.
# p-value less than 0.05 so reject H0.

# VALIDATION step: 3 assumption to check: (I) Normatily, (II) Equality of varience, (III) Independence assumption. 
plot(result) # Run multple times to view different graphics.
# If two are okay over the three then it is validated.
# if two and only two violation occur move to noo-parametric test : Kruskal-Wallis rank sum test
kruskal.test(VitC~Date)
# p-value < 0.05 reject H0.

# Hence we pursue the alternative.
# Pairwise comparison of means test : post-hoc test.
TukeyHSD(result, "Date")
# Each test is tested for signifigance using adjusted p-value (p adj)
# output : only one significant positive difference d21-d20 = 9.15 p adj = 0.0095832

# PRACTICE : HeadWt ~ Date

aov(HeadWt~Date)
result1=aov(HeadWt~Date)
summary(result1)
plot(result1)
# problem with homogeneity of varience, normality, 

result2=aov(log(HeadWt)~Date)
plot(result2)
# only one problem with 
TukeyHSD(result2, "Date")
# only one significant differnce d21-d20 = -0.4040304 p adj = 0.0004124


#Exercise 1:
treatment=c("control","control","control","treat","treat","treat" )
expression=c(0.99,1,0.24,1,93,2.36,1.96)
# comparing Qt to Ql Variables.

tapply(expression,treatment,mean) 
wilcox.test(expression,treatment)


#Exercise 2:
str(birthwt)
#Transforming a ql into a factor from a num. or int.
race=as.factor(race)
str(birthwt)
str(race)
# checking the relationship btwn bwt and race.
attach(birthwt)
tapply(bwt,race,mean)
result3=aov(bwt~race)
summary(result3)
par(mfrow=c(2,2))
plot(result)
TukeyHSD(result3,"race")
# mothers from race 1 has a higher weight than the other races: with a p adj value of 0.0428037

# two way ANOVA
result4=aov(VitC~Cult+Date)
summary(result4)

result5=aov(VitC~Cult*Date)
summary(result5)
boxplot(VitC~Cult+Date)
boxplot(VitC~Cult+Date,cex=0.5)

#VALIDATE RESULT
TukeyHSD(result5, "Date")

#Exercise 3: HeadWt
str(cabbages)
result6=aov(log(HeadWt)~Cult*Date)
summary(result6)
par(mfrow=c(1,1))
boxplot(HeadWt~Cult+Date)

#subsetting the dataset cabbages
result7=aov(log(HeadWt)~Date,)


#Example 2: barley
str(barley)
attach(barley)
#basic stat.
shapiro.test(yield)
shapiro.test(sqrt(yield))
tapply(yield, year, mean)
result8=aov(yield~variety)
summary(result8)
plot(result8)


#Example 3: immer
str(immer)
attach(immer)
boxplot(immer[,3:4])
shapiro.test(Y1)
which(Y1>160)
shapiro.test(Y1[Y1<160])
shapiro.test(Y2)
 
#Two way ANOVA with additive dataset
result9=aov(Y1~Var*Loc)
summary(result9)
result9i=aov(Y1~Var+Loc)
summary(result9i)
# ADDITION works
TukeyHSD(result9i)
TukeyHSD(result9i, "Var")


result10=aov(Y2~Var*Loc)
summary(result10)
result10i=aov(Y2~Var+Loc)
summary(result10i)


#another 
str(mammals)
attach(mammals)
boxplot(mammals)
shapiro.test(body)
shapiro.test(sqrt(body))
shapiro.test(log(body))
# the log is normally distributed.

shapiro.test(brain)
shapiro.test(sqrt(brain))
shapiro.test(log(brain))
#the log is normally distributed.

plot(log(body),log(brain))
abline(lm(log(brain)~log(body)))
cor.test(log(body),log(brain))
#p-value < 2.2e-16 : very significant correlation.
# make reliable predictions
summary(lm(log(body)~log(brain)))
# log(brain)=a + b log(body) ====>>> log(brain) = 2134 + 0.752log(body)
# REGRESSION MODELS.
# R squared explains the fitness of the model : Adjusted R-squared(most appropriate)

