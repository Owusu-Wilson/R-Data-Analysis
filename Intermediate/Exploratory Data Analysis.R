# =====================================================
# COMPREHENSIVE EDA SCRIPT IN R (BASE R)
# =====================================================

# Sample dataset
employees <- data.frame(
  ID = 1:6,
  Name = c("Alice", "Bob", "Charlie", "David", "Alice", NA),
  Department = c("HR", "IT", "Finance", "IT", "HR", "IT"),
  Age = c(25, NA, 30, 28, 25, 32),
  Salary = c(50000, 60000, NA, 55000, 50000, 58000)
)

# Another dataset for merging
departments <- data.frame(
  Department = c("HR", "IT", "Finance"),
  Manager = c("Martha", "John", "Sophia")
)

# =====================================================
# 1. DATA OVERVIEW
# =====================================================
print("==== 1. Data Overview ====")
head(employees)       # First few rows
dim(employees)        # Dimensions
colnames(employees)   # Column names
str(employees)        # Structure of dataset

# =====================================================
# 2. SUMMARY STATISTICS
# =====================================================
print("==== 2. Summary Statistics ====")
summary(employees)                 # Quick overview
mean(employees$Salary, na.rm=TRUE) # Average Salary
median(employees$Salary, na.rm=TRUE)
sd(employees$Salary, na.rm=TRUE)
min(employees$Salary, na.rm=TRUE)
max(employees$Salary, na.rm=TRUE)
quantile(employees$Salary, na.rm=TRUE)
table(employees$Department)        # Frequency of categorical variable

# =====================================================
# 3. MISSING VALUES
# =====================================================
print("==== 3. Missing Values ====")
is.na(employees)                    # Detect missing values
colSums(is.na(employees))           # Count missing per column

# Replace missing values
employees$Age[is.na(employees$Age)] <- mean(employees$Age, na.rm=TRUE)
employees$Salary[is.na(employees$Salary)] <- median(employees$Salary, na.rm=TRUE)

# =====================================================
# 4. DUPLICATES
# =====================================================
print("==== 4. Duplicates ====")
duplicated(employees)               # Detect duplicates
employees_unique <- unique(employees)
employees_unique

# =====================================================
# 5. OUTLIER DETECTION
# =====================================================
print("==== 5. Outlier Detection ====")
summary(employees_unique$Salary)    # Identify extremes
boxplot(employees_unique$Salary, main="Salary Boxplot", ylab="Salary")

# =====================================================
# 6. RELATIONSHIPS BETWEEN VARIABLES
# =====================================================

# Correlation (numeric)
print("==== 6a. Correlation ====")
cor(employees_unique$Age, employees_unique$Salary)

# Cross tables (categorical)
print("==== 6b. Cross Tables ====")
# Create Age_Group variable first
employees_unique$Age_Group <- ifelse(employees_unique$Age < 30, "Young", "Experienced")
table(employees_unique$Department, employees_unique$Age_Group)

# =====================================================
# 7. DISTRIBUTIONS
# =====================================================
print("==== 7. Distributions ====")
# Numeric variables
hist(employees_unique$Salary, main="Salary Distribution", xlab="Salary", col="lightblue", border="black")
hist(employees_unique$Age, main="Age Distribution", xlab="Age", col="lightgreen", border="black")

# Categorical variable
table(employees_unique$Department)
barplot(table(employees_unique$Department), main="Department Count", ylab="Frequency", col="lightcoral")

# =====================================================
# 8. FEATURE ENGINEERING / NEW VARIABLES
# =====================================================
print("==== 8. Feature Engineering ====")
# Salary after 10% bonus
employees_unique$Salary_Bonus <- employees_unique$Salary * 1.10

# Merge with department info
merged_data <- merge(employees_unique, departments, by="Department", all.x=TRUE)

print("Final Dataset:")
print(merged_data)
