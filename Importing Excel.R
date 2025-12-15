# Install if not already installed
install.packages("readxl")
library(readxl)

# Import Excel file, selecting sheet
data1 <- read_excel("students.xlsx", sheet = 1)         # by index
data2 <- read_excel("students.xlsx", sheet = "Sheet2")  # by name

# View first few rows
head(data1)

