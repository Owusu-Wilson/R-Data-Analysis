# Atomic Vector (Homogeneous)
num_vec <- c(1, 2, 3.5, 4)       # Double (default numeric)
int_vec <- c(1L, 2L, 3L)          # Integer (use 'L' suffix)
char_vec <- c("a", "b", "c")      # Character
log_vec <- c(TRUE, FALSE, TRUE)   # Logical

# List (Heterogeneous)
mixed_list <- list(10, "text", TRUE, c(1,2,3))

class(mixed_list)
print(mixed_list)

length(mixed_list)
mixed_list[-1]



# Create
my_list <- list(name="Ama", age=25, scores=c(90, 85, 78))

# Access
my_list$scores       # access by name
my_list[1]       # access by index

# Manipulate
length(my_list)    # number of elements
names(my_list)     # get names of elements

# Modify
my_list$age <- 26  # update element
my_list$city <- "Accra"   # add new element




patient_names <- c('Jane', 'Joe', 'Vic')
patient_ages <- c(45, 56, 54)

patient_data = list(name=patient_names, age=patient_ages)

names(patient_data)
View(patient_data)
print(patient_data)

