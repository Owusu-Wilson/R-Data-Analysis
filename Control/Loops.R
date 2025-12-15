patient_names <- c('John', 'Brine', 'Ivy', 'Awal')
temps <- c(36.8, 37.9, 37.5, 38.6)
continent_codes <- c('AF', 'AS', 'AF', 'EU')

patient_positions = seq_along(patient_names)

for(i in patient_positions){
  print(paste(i, patient_names[i]))
}

dummy_weights = c()
length(dummy_weights)
## WHile loops
x <- 20
while (x <= 130) {
  print(x)
  dummy_weights[length(dummy_weights) + 1] <- x
  x <- x + 5
}

dummy_weights
