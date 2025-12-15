#1. Basic Arithmetic Operations
# Integer arithmetic (L suffix denotes integers)
x <- 10L
y <- 3L

add <- x + y      # 13L
sub <- x - y      # 7L
mul <- x * y      # 30L
div <- x / y      # 3.333333 (converts to numeric!)
int_div <- x %/% y # 3L (integer division)
mod <- x %% y     # 1L (remainder/modulo)
power <- x ^ 2    # 100L (integer exponent)


# 2. Integer-Specific Functions
# Integer division and modulo
a <- 17L
b <- 5L

a %/% b  # 3L (quotient)
a %% b   # 2L (remainder)

# Verification: (a %/% b) * b + (a %% b) == a
# (3L * 5L) + 2L = 15L + 2L = 17L ✓



# 3. Sequence Generation
# Creating integer sequences
seq1 <- 1:10       # 1L to 10L
seq2 <- seq.int(5, 15)  # 5L to 15L
seq3 <- seq.int(0, 100, by=10)  # 0L, 10L, 20L, ..., 100L

# Replication
rep(1:3, times=2)   # 1L, 2L, 3L, 1L, 2L, 3L
rep(1:3, each=2)    # 1L, 1L, 2L, 2L, 3L, 3L



# 4. Cumulative Operations

nums <- c(2L, 4L, 6L, 8L, 10L)

cumsum(nums)   # 2L, 6L, 12L, 20L, 30L (cumulative sum)
cumprod(nums)  # 2L, 8L, 48L, 384L, 3840L (cumulative product)
cummax(nums)   # 2L, 4L, 6L, 8L, 10L (cumulative max)
cummin(nums)   # 2L, 2L, 2L, 2L, 2L (cumulative min)


# 5. Statistical Functions for Integers
values <- c(5L, 10L, 15L, 20L, 25L)

sum(values)      # 75L
mean(values)     # 15.0 (converts to numeric)
median(values)   # 15L
min(values)      # 5L
max(values)      # 25L
range(values)    # 5L 25L

# Integer-specific statistics
which.max(values)  # 5 (position of max)
which.min(values)  # 1 (position of min)

# 6. Bitwise Operations
# Bitwise operations (rare but useful)
a <- 5L  # Binary: 0101
b <- 3L  # Binary: 0011

bitwAnd(a, b)  # 1L (0001)
bitwOr(a, b)   # 7L (0111)
bitwXor(a, b)  # 6L (0110)
bitwNot(a)     # -6L (in two's complement)
bitwShiftL(a, 2)  # 20L (010100)
bitwShiftR(a, 1)  # 2L (0010)


# 7. Integer Conversion & Assertion
# Conversion
as.integer(3.7)    # 3L (truncates decimals)
as.integer("42")   # 42L
as.integer(TRUE)   # 1L
as.integer(FALSE)  # 0L

# Testing
is.integer(5L)    # TRUE
is.integer(5)     # FALSE (it's numeric)
is.wholenumber(5.0) # TRUE (from pracma package)

# Special integer values
NA_integer_       # Missing integer value
.Machine$integer.max  # Maximum integer value (typically 2147483647L)