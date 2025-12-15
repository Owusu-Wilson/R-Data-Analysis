# Creation & Conversion
flag <- TRUE                  # Direct assignment
test <- 5 > 3                 # Comparison result (TRUE)
as.logical(1)                # Convert from numeric (TRUE)
as.logical(0)                # Convert from numeric (FALSE)

# Testing & Inspection
is.logical(flag)             # Returns TRUE
typeof(flag)                 # "logical"

# Logical Operations
!flag
# Negation (FALSE)
flag & TRUE                  # AND (TRUE)
flag | FALSE                 # OR (TRUE)
xor(TRUE, FALSE)             # Exclusive OR (TRUE)

# Vector Operations
which(c(TRUE, FALSE, TRUE))  # Returns indices (1, 3)
any(c(TRUE, FALSE))          # Returns TRUE
all(c(TRUE, FALSE))          # Returns FALSE

# Coercion & Handling
as.integer(flag)             # Convert to 1/0
is.na(NA)                    # Check for missing (TRUE)
na.rm = TRUE                 # Remove NAs in calculations