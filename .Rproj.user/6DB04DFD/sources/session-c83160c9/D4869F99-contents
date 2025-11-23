setwd("~/Trainings/R_eanbit_icipe_2018/")


mydata = read.table(file="../Previous_R_material/R_tutorial/fev_dataset.txt", header = TRUE)

# subsetting: taking a subset from a data frame
# str() is for "structure", gives you information about how things are encoded inside any object
str(mydata)

# I want to get the heights of the boys (mydata$Gender == 1)
mydata$Gender == 1 # a vector of TRUEs and FALSEs
# such a vector can be used as a MASK to select values corresponding to the positions where the mask contains TRUE
mydata$Gender == 1 -> mask_of_length_654
# in out case, this is same as:
mydata$Gender != 0 -> mask_of_length_654
mydata$Gender > 0 -> mask_of_length_654

mydata$Ht[2:5] # selecting positions 2 to 5
# same as:
mydata$Ht[c(2,3,4,5)]
# also same as:
mydata$Ht[seq(2,5)]
mydata$Ht[mask_of_length_654] # outputting only 336 values corresponding to the heights of boys

