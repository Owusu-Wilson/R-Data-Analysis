# SESSION 6: DATA WRANGLING IN R
# ==========================================
# Sample datasets
employees <- data.frame(
  ID = 1:5,
  Name = c("Alice", "Bob", "Charlie", "David", "Eve"),
  Department = c("HR", "IT", "Finance", "IT", "HR"),
  Age = c(25, 32, 30, 28, 26),
  Salary = c(50000, 60000, 55000, 58000, 52000)
)

departments <- data.frame(
  Department = c("HR", "IT", "Finance"),
  Manager = c("Martha", "John", "Sophia")
)

# View datasets
print(employees)
print(departments)

# ------------------------------------------
# 01. FILTERING & SELECTING
# ------------------------------------------

# Filter employees in IT department
it_employees <- subset(employees, Department == "IT")
print(it_employees)

# Select specific columns
selected_columns <- employees[, c("Name", "Salary")]
print(selected_columns)

# Using dplyr (optional, cleaner)
library(dplyr)
it_employees_dplyr <- employees %>% filter(Department == "IT") %>% select(Name, Salary)
print(it_employees_dplyr)

# ------------------------------------------
# 02. RESHAPING DATA
# ------------------------------------------

# Example: wide to long format
library(tidyr)
long_data <- employees %>%
  pivot_longer(cols = c(Age, Salary), names_to = "Attribute", values_to = "Value")
print(long_data)

# Example: long to wide format
wide_data <- long_data %>%
  pivot_wider(names_from = "Attribute", values_from = "Value")
print(wide_data)

# ------------------------------------------
# 03. MERGING / JOINING DATASETS
# ------------------------------------------

# Merge employees with departments to get manager info
merged_data <- merge(employees, departments, by = "Department", all.x = TRUE)
print(merged_data)

# Using dplyr joins
merged_data_dplyr <- employees %>% left_join(departments, by = "Department")
print(merged_data_dplyr)

# ------------------------------------------
# 04. FEATURE ENGINEERING / NEW VARIABLES
# ------------------------------------------

# Create new variable: Salary after 10% bonus
employees$Salary_Bonus <- employees$Salary * 1.10
print(employees)

# Create new variable: Age group
employees$Age_Group <- ifelse(employees$Age < 30, "Young", "Experienced")
print(employees)



# SESSION 6: DATA WRANGLING IN R (BEGINNER-FRIENDLY)
# ===================================================

# Sample datasets
employees <- data.frame(
  ID = 1:5,
  Name = c("Alice", "Bob", "Charlie", "David", "Eve"),
  Department = c("HR", "IT", "Finance", "IT", "HR"),
  Age = c(25, 32, 30, 28, 26),
  Salary = c(50000, 60000, 55000, 58000, 52000)
)

departments <- data.frame(
  Department = c("HR", "IT", "Finance"),
  Manager = c("Martha", "John", "Sophia")
)

# View datasets
print(employees)
print(departments)

# ------------------------------------------
# 01. FILTERING
# ------------------------------------------

# Employees in IT department
it_employees <- employees[employees$Department == "IT", ]
print(it_employees)

# ------------------------------------------
# 02. SELECTING COLUMNS
# ------------------------------------------

# Only Name and Salary
name_salary <- employees[, c("Name", "Salary")]
print(name_salary)

# ------------------------------------------
# 03. RESHAPING (LONG FORMAT)
# ------------------------------------------

# Convert Age and Salary into long format manually
long_data <- data.frame(
  ID = rep(employees$ID, 2),
  Name = rep(employees$Name, 2),
  Attribute = c(rep("Age", nrow(employees)), rep("Salary", nrow(employees))),
  Value = c(employees$Age, employees$Salary)
)
print(long_data)

# ------------------------------------------
# 04. MERGING / JOINING
# ------------------------------------------

# Merge employees with departments to get manager info
merged_data <- merge(employees, departments, by = "Department", all.x = TRUE)
print(merged_data)

# ------------------------------------------
# 05. CREATING NEW VARIABLES
# ------------------------------------------

# Salary after 10% bonus
employees$Salary_Bonus <- employees$Salary * 1.10

# Age group
employees$Age_Group <- ifelse(employees$Age < 30, "Young", "Experienced")

print(employees)

