# LOOPS SOLUTIONS
# Q1
marks <- c(55, 67, 45, 78, 90, 34, 65, 88, 73, 59)

for (i in 1:length(marks)) {
  result <- ifelse(marks[i] >= 50, "Pass", "Fail")
  cat("Student", i, ":", marks[i], "-", result, "\n")
}


# Question 2: Sum of Even Numbers 1–20
sum_even <- 0
for (i in 1:20) {
  if (i %% 2 == 0) {
    sum_even <- sum_even + i
  }
}
print(sum_even)


#Question 3: First 10 Fibonacci Numbers

fib <- numeric(10)
fib[1] <- 0
fib[2] <- 1

for (i in 3:10) {
  fib[i] <- fib[i-1] + fib[i-2]
}
print(fib)



#FUNCTIONS SOLUTIONS

#Question 1: BMI Function with Comment Using switch

calculate_bmi <- function(weight, height) {
  bmi <- weight / (height^2)
  
  # Determine BMI category
  category <- switch(
    TRUE,
    bmi < 18.5  -> "Underweight",
    bmi >= 18.5 & bmi < 25 -> "Normal weight",
    bmi >= 25 & bmi < 30 -> "Overweight",
    bmi >= 30 -> "Obese"
  )
  
  cat("BMI:", round(bmi, 2), "- Category:", category, "\n")
  return(bmi)
}

# Test example
calculate_bmi(70, 1.75)   # Normal weight
calculate_bmi(50, 1.60)   # Underweight
calculate_bmi(90, 1.75)   # Overweight/Obese

#Question 2: Prime Number Check Function

is_prime <- function(n) {
  if (n <= 1) return(FALSE)
  for (i in 2:(n-1)) {
    if (n %% i == 0) return(FALSE)
  }
  return(TRUE)
}

# Test numbers 2 to 10
for (num in 2:10) {
  cat(num, "is prime?", is_prime(num), "\n")
}
