#Most commonly used in R (especially for datasets).

#Table-like structure: rows & columns.

#Each column can have different data types.

df <- data.frame(
  Name = c("Ama", "Kofi", "Akua"),
  Age = c(23, 30, 25),
  Passed = c(TRUE, FALSE, TRUE)
)

View(df)

# Create
df <- data.frame(
  Name=c("Ama","Kofi","Akua"),
  Age=c(23, 30, 25),
  Passed=c(TRUE, FALSE, TRUE)
)

# Access
df$Name         # column by name
df[1, ]         # first row
df[, "Age"]     # Age column
df$Age

df[2, 'Age']

mapping <- data.frame(
  x= c(12, 4, 5, 6, 7,1),
  y=c(1, 4, 6, 8, 10, 12)
)
View(mapping)

meanX <- sum(mapping$x) / length(mapping$x)
print(meanX)
mean(mapping$x)


help(mean)

meanX == mean(mapping$x)


sum(12, 4, 5, 6, 7,1) /6
# Manipulate
nrow(df)        # number of rows
ncol(df)        # number of columns
summary(df)     # quick stats
str(df)         # structure

# Modify
df$Grade <- c("A","B","A")  # add new column
df[2, "Age"] <- 31          # update row 2, col "Age"


#5. Merging/Joining
# Left join (keep all rows from df1)
merge(df1, df2, by = "id", all.x = TRUE)

# dplyr equivalent
left_join(df1, df2, by = "id")


#. Subsetting a DataFrame
# Sample data
df <- data.frame(
  id = 1:5,
  name = c("Alice", "Bob", "Charlie", "David", "Eve"),
  score = c(85, 92, 78, 90, 88)
)

# Base R: Subset rows where score > 85 AND name != "Charlie"
subset_df <- subset(df, score > 85 & name != "Charlie")
print(subset_df)


#2. Renaming Columns
# Using base R
colnames(df) <- c("FullName", "Years", "Result")

# OR rename specific columns
colnames(df)[2] <- "Age_in_Years"

# Add a new column directly
df$Score <- c(90, 75, 88, 95)

# Add a calculated column
df$AgeNextYear <- df$Age + 1



