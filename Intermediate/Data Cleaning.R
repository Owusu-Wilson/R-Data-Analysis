# SESSION 5: DATA CLEANING IN R
# ==========================================
# Sample dataset
data <- data.frame(
  Name = c("Alice", "Bob", "Charlie", "David", "Alice"),
  Age = c(25, NA, 30, 28, 25),
  Salary = c(50000, 60000, NA, 55000, 50000),
  Department = c("HR", "IT", "Finance", "IT", "HR")
)

# View the original dataset
print(data)

# ------------------------------------------
# 01. HANDLING MISSING VALUES
# ------------------------------------------

# Detect missing values
is_na_matrix <- is.na(data)
print(is_na_matrix)

# Remove rows with missing values
data_no_na <- na.omit(data)
print(data_no_na)

# Replace missing values (e.g., Age -> mean, Salary -> median)
data$Age[is.na(data$Age)] <- mean(data$Age, na.rm = TRUE)
data$Salary[is.na(data$Salary)] <- median(data$Salary, na.rm = TRUE)
print(data)

# ------------------------------------------
# 02. REMOVING DUPLICATES
# ------------------------------------------

# Find duplicated rows
duplicated_rows <- duplicated(data)
print(duplicated_rows)

# Remove duplicates
data_unique <- unique(data)
print(data_unique)

# ------------------------------------------
# 03. OUTLIER DETECTION
# ------------------------------------------

# Summary statistics
summary(data$Salary)

# Boxplot to visualize outliers
boxplot(data$Salary, main = "Salary Boxplot", ylab = "Salary")

# Optional: remove outliers (example: Salary > 60000)
data_no_outliers <- subset(data, Salary <= 60000)
print(data_no_outliers)

# ------------------------------------------
# 04. RENAMING COLUMNS
# ------------------------------------------

# Rename columns
colnames(data) <- c("Employee_Name", "Employee_Age", "Employee_Salary", "Dept")
print(data)

# Trim whitespace from character columns
data$Dept <- trimws(data$Dept)
print(data)
