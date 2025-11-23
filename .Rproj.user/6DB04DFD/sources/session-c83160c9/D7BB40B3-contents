# NA is the token or atomic object for a missing datum (Not Available)
NA
na # case-sensitive!
# five observations, the third being missing:
c(100,120,NA,45,2) -> my_observations
length(my_observations)
as.integer("ghgrgr") # impossible to convert into an integer, hence an NA is produced

## SUBSETTING FROM A VECTOR
# one extracts one element from a vector using an index within SQUARE brackets:
my_observations[1]
my_observations[2:5] # from pos 2 to pos 5

# one can also select non-contiguous positions:
my_observations[1,3] # error: not a bidimensional object
my_observations[c(1,3)] # giving a vector of positions
my_observations[c(1,3,2,1,1)] # we can select the same position several times

# what happens if we go out of bounds?
length(my_observations)
my_observations[20] # datum not available

# we can change elements of a vector by assigning to them:
my_observations[1]
my_observations[1] <- 50
my_observations

my_observations[20] <- 50

# is.na() is a function to test if an object is NA
is.na(5)
is.na(NA)
is.na(my_observations)
sum(is.na(my_observations))
# above is the way to get the number of missing data in the vector of observations

# sum() performs the arithmetic sum on a vector
sum(c(1,2,4,5,9,1))

## VECTORIZATION IN R

# in R, all functions that we have seen working on single objects naturally work also on vectors of any size
as.integer("hallo")
as.integer(c("hallo", "54.5", "05"))

3 + 4
c(2,3) + c(5,-1)
(3,4,5) # incorrect syntax

seq(from=0,to=1,by=0.02) -> regular_vec
regular_vec * 2 # multiplies by 2 each element of regular_vec
regular_vec * c(1,-1,2)
# ALL operations are naturally vectorized in R, and when necessary, the vector of smaller size is recycled, with a warning in case the longest size is not a multiple of the shortest
regular_vec*my_observations
sum(is.na(regular_vec*my_observations))

# Useful functions:
# to get the mean or average value: mean()
myvec = c(12,3,2,56,-4.3,45,2.3,2)
mean(myvec)
# we verify "by hand":
sum(myvec)/length(myvec)

# mean on a vector containing NAs:
mean(my_observations)
3 + 4 + 6 + 1 + NA
# to ignore the NA values, we use the option na.rm:
mean(my_observations,na.rm=TRUE)
?mean
?sample
# to get a random sample from a vector without replacement:
sample(x = regular_vec, size = 10)
sample(seq(1,10000), 10)

# with replacement:
sample(myvec, size=10, replace = TRUE)

## IMPORTING DATA FROM A FILE

# the current working directory is:
getwd()

# I can change my working directory:
setwd("~/Trainings/Previous_R_material/R_tutorial")

# read.table() to open a data file:
mydata = read.table(file="fev_dataset.txt")
# we must use the option header=TRUE to say that the first row is a header row:
mydata = read.table(file="fev_dataset.txt", header = TRUE)

# this is the first instance of a data frame that we will manipulate
is.vector(mydata)
is.data.frame(mydata)
typeof(mydata)
class(mydata)
# a data frame is a list of columns
# asking for the dimensions of the object:
dim(mydata)
# first item in the resulting vector is the number of rows, second is the number of columns

# Displaying the beginning of a data frame: function head()
head(mydata)
# getting subsets from a data frame:
mydata[4,2] # 4th row, 2nd column

# in a data frame, columns can also be designated by their names (as a string)
mydata[4,"FEV"]
mydata[4,"Fev"] # column does not exist
mydata[4:8,"FEV"] # multiple rows
mydata[4:8,c("Age","FEV")] # multiple rows and multiple columns

# very versatile function: summary()
summary(mydata)

# producing the vector of observations corresponding to a given variable: df$variable

mydata$FEV

# BASIC PLOTS
plot(x=mydata$Age, y=mydata$Ht) # graphical function to draw a scatterplot

# to draw the distribution of ages in your cohort:
hist(mydata$Age)
# changing the title and the x-axis label
hist(mydata$Age, main="Happy with my first plot", xlab = "Age of participant")
