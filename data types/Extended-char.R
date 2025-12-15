# 1. Create Sample Data Frame with Countries

# Create data frame with country information
sales_data <- data.frame(
  product_id = c(101, 102, 103, 104, 105, 106, 107, 108),
  product_name = c("Laptop", "Phone", "Tablet", "Monitor", "Keyboard", 
                   "Mouse", "Headphones", "Camera"),
  country = c("USA", "UK", "USA", "Germany", "UK", "USA", "Germany", "Japan"),
  sales = c(1200, 800, 950, 1100, 600, 750, 900, 1300)
)

# View the data frame
print(sales_data)


# Method 1: Using unique()
unique_countries <- unique(sales_data$country)
print(unique_countries)
# Output: "USA" "UK" "Germany" "Japan"

# Method 2: Using levels() (if country is a factor)
# First convert to factor if needed
sales_data$country <- as.factor(sales_data$country)
unique_countries_factor <- levels(sales_data$country)
print(unique_countries_factor)
# Output: "Germany" "Japan" "UK" "USA" (alphabetical order)