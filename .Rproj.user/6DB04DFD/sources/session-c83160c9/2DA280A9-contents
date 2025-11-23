4+3 # simple addition
4*2 # this is an arithmetic multiplication
# comments are useful and necessary to be able to understand your script
# the amount of spaces doesn't matter much in a command:
3 +    4
3+4
# The most basic data container in R is the VECTOR.
# Even a single integer value (whole number) is nothing but a VECTOR of length 1.
# The "[1]" in the output display is an indicator of the position of the datum in the output vector.
# Indices (aka positions) in a vector start at 1.

### VARIABLE ASSIGNMENT
# Variable assignment in R can be written in three different but equivalent forms:
# value -> variable
# OR
# variable <- value
# OR
# variable = value

# !!!!! BEWARE! One CANNOT write:
# variable -> value

# assigning the result of 3+4 into a variable we call v:
3+4 -> v
v
# making a copy of v called b:
b <- v

# So far we have seen vectors of length 1:
is.vector(b)
is.vector(67)

# What if we want to build larger vectors? We use the c() function to do so.
# Forgetting parentheses in a function call is a sin:
is.vector 67
is.vector
is.vector()
c(3,5,748,434,2,1,-2,1000,434,53,12,1,1,0,-1,1)# c() takes an arbitrary number of arguments and combines them all into a single vector

# Let's save this into a variable called longvec:
c(3,5,748,434,2,1,-2,1000,434,53,12,1,1,0,-1,1) -> longvec
# getting the number of elements in a vector: function length()
length(longvec)
# R is case-sensitive and typo-sensitive:
lenght(longvec)
Length(longvec)
LENGTH(longvec)

# There are three basic data types in R:
# - numeric, aka double: for all numbers
# - logical: for TRUE or FALSE
# - character: for pieces of text, called strings
# The function typeof() tells the type of the objects.
typeof(54)
typeof(Sam) # will try to find the object Sam in the current environment
# Every time one writes an unquoted piece of text, R will see there an object identifier.
typeof("Sam") # character
typeof(TRUE) # logical
typeof(FALSE) # logical
typeof("FALSE") # character
TRUE # known token
True # unknown

# a vector contains elements of the same type.
# try to create a vector containing numbers and strings:
c("EER", 56, 4.6, "hello", 'srqr')
# it coerces all elements into character mode. Automatic type conversion always coerces to the "more flexible" type.

# We introduce the equality test or operator: DOUBLE EQUAL sign
56 == '56' # TRUE, *after automatic (aka implicit) type conversion*

identical(56,'56') # correct way to test for identity: answer here is FALSE

# GETTING HELP ON A FUNCTION
?identical
identical(x=56,y='56') # strictly equivalent to the previous function call. Here we have named explicitly the arguments
identical(y=45)

# it is always possible (and a good thing) to name the arguments of a function explicitly when performing the function call, but for that you must have the right names for the formal parameters:
identical(a=1,b=0)

# coercion of logical into numeric values:
c(TRUE,1,4,3)
# TRUE is automatically converted into 1
# and FALSE into 0
c(TRUE, 1, 3, 4, FALSE, 0)

# also when forced into arithmetic operations:
1 + TRUE
1 == TRUE
FALSE + FALSE


# another function to create linear sequences: seq()
seq(from=2, to=14, by=3)
# when one names all the arguments, their order does not matter:
seq(to=14, by=3, from=2)

# if I don't name the arguments, I must know in which order they come:
seq(2,10)
seq(10,2)
seq(2,100,10)
seq(from=2,to=100,by=10) # same
# convenient argument: length.out
seq(from=2, to=100, length.out=5)
?seq # to learn about that command


typeof(seq(from=2, to=100, length.out=5))

# forcing a variable to integer mode: you have to add "L" right after the integer
a = 4
b = 4L
typeof(a)
typeof(b)

# explicit conversion functions exist: they are all called "as.<........>()"
as.integer(a)
as.character(a)
as.numeric(FALSE)
as.character(FALSE)
as.numeric("45.3")
as.numeric("dfdff") # Warning, not error!!

identical(a=1,b=0) -> gaga # gaga variable not created, since the error is fatal
as.numeric("dfdff") -> gaga # warning message produced but the result has been computed and saved into gaga
