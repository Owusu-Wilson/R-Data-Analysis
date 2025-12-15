# Basic arithmetic
x <- 10.5
y <- 3.2

add <- x + y      # 13.7
sub <- x - y      # 7.3
mul <- x * y      # 33.6
div <- x / y      # 3.28125
power <- x ^ 2    # 110.25
mod <- x %% y     # 0.9 (remainder)
int_div <- x %/% y # 3 (integer division)


#2. Rounding Functions
z <- 7.856

round(z, digits=1)  # 7.9
ceiling(z)          # 8 (round up)
floor(z)            # 7 (round down)
trunc(z)            # 7 (truncate decimal)
signif(z, digits=2) # 7.9 (significant digits)


#3. Logarithmic & Exponential Functions
# Logarithms
log(100)        # Natural log (4.60517)
log10(100)      # Base 10 (2)
log2(8)         # Base 2 (3)
log(100, base=5) # Custom base (2.861353)

# Exponential
exp(2)          # e^2 (7.389056)
expm1(1)        # e^1 - 1 (1.718282) (more precise for small values)


#4. Trigonometric Functions 
angle <- pi/4  # 45 degrees in radians

sin(angle)     # 0.7071068
cos(angle)     # 0.7071068
tan(angle)     # 1
asin(0.5)      # 0.5235988 radians (30 degrees)
acos(0.5)      # 1.047198 radians (60 degrees)
atan(1)        # 0.7853982 radians (45 degrees)



#5. Statistical Functions
numbers <- c(1.2, 3.4, 5.6, 7.8, 9.0)

sum(numbers)      # 27.0
mean(numbers)     # 5.4
median(numbers)   # 5.6
sd(numbers)       # 3.04959 (standard deviation)
var(numbers)      # 9.3 (variance)
min(numbers)      # 1.2
max(numbers)      # 9.0
range(numbers)    # 1.2 9.0
quantile(numbers) # 0% 25% 50% 75% 100%
# 1.2 3.4 5.6 7.8 9.0

#6. Special Values Handling
# Infinity
1/0      # Inf
-1/0     # -Inf
is.inf(1/0) # TRUE

# Not a Number
0/0      # NaN
sqrt(-1) # NaN (with warning)
is.nan(0/0) # TRUE

# Missing Values
x <- c(1, 2, NA, 4)
mean(x)        # NA
mean(x, na.rm=TRUE) # 2.333333
is.na(x)       # FALSE FALSE TRUE FALSE


#7. Vectorized Operations
# All operations work element-wise on vectors
a <- c(1.5, 2.5, 3.5)
b <- c(0.5, 1.5, 2.5)

a + b     # 2.0 4.0 6.0
a * b     # 0.75 3.75 8.75
a^2       # 2.25 6.25 12.25
sqrt(a)   # 1.224745 1.581139 1.870829

# Matrix operations
matrix(1:4, nrow=2) %*% matrix(5:8, nrow=2)  # Matrix multiplication






