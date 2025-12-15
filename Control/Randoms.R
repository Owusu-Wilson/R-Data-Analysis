patient_names <- c('John', 'Brine', 'Ivy', 'Awal')
temps <- c(36.8, 37.9, 37.5, 38.6)
continent_codes <- c('AF', 'AS', 'AF', 'EU')

df <- data.frame(
  name=patient_names,
  temp = temps,
  cont_code = continent_codes
)

sample_data <- sample(df, 100, replace = TRUE )
View(sample_data)

a <- 'some value'
numbers <- 1:30
x <- 1
repeat{
  print(numbers[x])
  x <- x + 1
  if (numbers[x] %% 2 == 0) {
    print('Crietiria met', numbers[x])
    break
  }
  
}







