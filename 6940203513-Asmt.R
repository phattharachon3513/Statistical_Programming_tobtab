# this the comment in R
ls()
x<-5
rm(x)
help("for")
print("Hello world");
#x<-scan()
X<- c(2,3,4,5)
history()
#setwd()
getwd()
## Getting Started

## Hello World
print("hello world")

## Basic operator
1 + 1
2 * 5
8 - 3
5 / 2

## Comment
# this is a comment

## Data Types
# Numeric, Character,and Logical 
# It can be check by following command: 
is.numeric(100)
is.character("hello")
is.logical(TRUE)

## Compare operators
# == != > < >= <= 

# Example command
1 + 1 == 2 # TRUE
2 * 2 != 4 # FALSE

## Variables
# numeric variables
income <- 15000
expense <- 12500
saving <- income - expense
print(saving)

# character variables
text <- "hello world"
text <- "updated text 555"
print(text) # updated text 555

# we can use <- or = to create a new variable
x <- 100
x =  100

# remove variable
rm(x)

## Data Structures
# Main data Structures of R consists of Vector, Matrix, List, and DataFrame

# create vectors
friends <- c("john", "mary", "anna", "david", "henry")
ages <- c(25, 22, 30, 28, 32)
movie_lover <- c(TRUE, TRUE, FALSE, FALSE, TRUE)

# subset in the vector
friends[1]
friends[2]
friends[3]
friends[4]
friends[5]

# update values in the vector 
friends[1] <- "superman"
friends[2] <- "captain marvel"

## DataFrame
# DataFrame is data in a form of Columns, Rows as Excel.
# create dataframe from vectors
df <- data.frame(friends, ages, movie_lover)
View(df)

# Check
ages[5] = ""
# Re-create the dataframe from vectors
df <- data.frame(friends, ages, movie_lover)
View(df)

# Reference: https://bdi.or.th/big-data-101/r-programming-language-basic-data-science/
C1 <- 1:10
C2 <- seq(5, 50, by = 5)
C3 <- c(5, 10, 15, 20, NA, 30, 35, NA, 45, 50)
stdError <- function(x) sqrt(var(x) / length(x))

ls()

------
stat_summary <- function(x) {
  data.frame(
    N       = sum(!is.na(x)),
    N_miss  = sum(is.na(x)),
    Mean    = mean(x, na.rm = TRUE),
    SE_Mean = stdError(x[!is.na(x)]),
    StDev   = sd(x, na.rm = TRUE),
    Minimum = min(x, na.rm = TRUE),
    Median  = median(x, na.rm = TRUE),
    Maximum = max(x, na.rm = TRUE)
  )
}


result <- rbind(
  C1 = stat_summary(C1),
  C2 = stat_summary(C2)
)
print(result)

sum(is.na(C3))                 
mean(C3, na.rm = TRUE)         

