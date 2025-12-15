# Creation & Conversion
x <- 42.5                    # Direct assignment
y <- as.numeric("7.2")       # Convert from character
z <- as.double(3)           # Alternative conversion





# Testing & Inspection
is.numeric(x)                # Returns TRUE
is.double(x)                 # Returns TRUE
typeof(x)                    # "double"

x<-12.724
# Mathematical Operations
round(x, digits=2)           # Rounding
ceiling(x) 
# Round up
floor(x)                    # Round down
abs(-5.3)                   # Absolute value
sqrt(16)                    # Square root
log(100, 2)                    # Natural logarithm
exp(2)                      # Exponential

a <-80
help('sqrt')
# Special Values
is.finite(Inf)               # FALSE
is.infinite(Inf)             # TRUE
is.nan(a)                  # TRUE

#===============================================

# Create data frame with numeric columns
weather_data <- data.frame(
  date = c("Mon", "Tue", "Wed", "Thu", "Fri"),
  temp_c = temperatures,
  humidity = c(65, 70, 68, 71, 75),
  rainfall_mm = c(0.0, 2.3, 0.0, 5.1, 1.8)
)


# Perform numeric operations
weather_data$avg_temp <- rowMeans(weather_data[, c("temp_c", "humidity")/2])
weather_data$temp_f <- weather_data$temp_c * 9/5 + 32

# Calculate statistics
mean_temp <- mean(weather_data$temp_c)
max_rainfall <- max(weather_data$rainfall_mm)



# Creating numeric data
temperatures <- c(22.5, 23.1, 19.8, 21.3, 20.7)
prices <- c(12.99, 9.99, 15.49, 8.75, 11.25)