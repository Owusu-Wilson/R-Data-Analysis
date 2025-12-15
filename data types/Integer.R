# Creation & Conversion
a <- 42L                     # Explicit integer (L suffix)
b <- as.integer(7.8)         # Truncates decimals
c <- as.integer("5")         # Convert from character
seq <- 1:10                  # Sequence of integers

# Testing & Inspection
is.integer(a)                # Returns TRUE
typeof(a)                    # "integer"

# Mathematical Operations
a + 3L                       # Integer arithmetic
a %% 5                       # Modulo operation
a %/% 3                      # Integer division

# Sequence Generation
seq.int(from=1, to=10)       # Integer sequence
rep(1:3, times=2)            # Replicate integers



#=======================================================


# Creating integer data
product_ids <- c(101L, 102L, 103L, 104L, 105L)
quantities <- c(50L, 75L, 30L, 100L, 25L)