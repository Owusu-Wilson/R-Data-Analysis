# Create a diverse data frame
mixed_data <- data.frame(
  patient_id = 101:105,                    # Integer
  name = c("John", "Sarah", "Mike", "Emma", "David"),  # Character
  age = c(25, 42, 37, 29, 51),            # Integer
  height_cm = c(175.5, 162.3, 180.0, 168.7, 177.2),  # Numeric
  weight_kg = c(70.2, 58.1, 85.3, 61.9, 76.4),      # Numeric
  has_insurance = c(TRUE, TRUE, FALSE, TRUE, FALSE), # Logical
  blood_type = factor(c("A+", "B+", "O-", "AB+", "A+")),  # Factor
  admission_date = as.Date(c("2023-01-15", "2023-02-20", 
                             "2023-03-10", "2023-04-05", "2023-05-12"))  # Date
)


View(mixed_data)

table(mixed_data$has_insurance, mixed_data$blood_type)


#===========================================

#2. Check Data Types of All Columns
# View the data frame
print(mixed_data)
# Check structure of the data frame
str(mixed_data)

# Check class of each column specifically
sapply(mixed_data, class)


#===========================================
#3. Get Summary Statistics for Numeric Columns
# Get summary for all columns (shows appropriate stats per type)
summary(mixed_data)
  

# Get detailed stats for numeric columns only
numeric_stats <- sapply(mixed_data[, c("age", "height_cm", "weight_kg")], function(x) {
  c(Mean = mean(x), SD = sd(x), Min = min(x), Max = max(x), 
    Median = median(x), IQR = IQR(x))
})
print(t(numeric_stats))

mixed_data$name

