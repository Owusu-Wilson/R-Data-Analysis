x <- 450
y <- -2

# Addition
x + y

# Subtraction

x-y

# Multiplication
num1 <- 12
num2 <- 2

(num1 * num2) - y


# Division
num1/num2


# Modulo Operator (Returns the remainder of division)
12 %% 5

# E
# Install once
install.packages("readxl")

# Load
library(readxl)


project.data <- readxl::read_excel("D://R Data Analysis/data types/All__data.xlsx")

View(project.data)
colnames(project.data)


