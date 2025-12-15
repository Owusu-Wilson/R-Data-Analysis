# Create
gender <- factor(c("Male", "Female", "Female", "Male"))


# Inspect
levels(gender)       # categories
nlevels(gender)      # number of categories
table(gender)        # frequency table

# Modify
gender <- factor(gender, levels=c("Female","Male"))  # reorder
