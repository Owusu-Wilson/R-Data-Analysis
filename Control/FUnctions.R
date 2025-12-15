add_two_numbers <- function(num1, num2)
{
  print(num1 + num2)
}

add_two_numbers(23, 56)

geom_mean <- function(vect){
  n <- length(vect)
  result <- prod(vect) ^ (1/n)
  return(result)
  
}

x = c(12, 65, 76, 3, 9, 10, 100, 200, 55, 2)
mean(x)
sd(x)
geom_mean(x)
