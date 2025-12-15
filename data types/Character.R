# Creation & Conversion
name <- "R Programming"       # Basic string
path <- as.character(42)     # Convert from numeric

# Testing & Inspection
is.character(name)           # Returns TRUE
nchar(name) 
# Character count (14)
substr(name, 3, 7)           # Substring extraction ("Progr")


# Manipulation
paste("Hello", "World", 'Im Here')      # Concatenation ("Hello World")
paste0("Ind", "400")             # No space ("AB")
toupper(name)                # Convert to uppercase
tolower(name)                # Convert to lowercase
trimws("  text  ")           # Remove whitespace

# Pattern Matching
grep("tom", "I go to school on Tuesdays")           # Pattern search (returns 1)

grepl("go", "I go to school on Tuesdays")  

grepl("Prog", name) 
# Returns TRUE

name <- "R Programming To this R" 


sub("R", "Python",name)     # Replace first occurrence

#Installing the stringr package

library('stringr')

# Advanced (stringr package)
stringr::str_length(name)    # Character count
stringr::str_detect(name, "Prog")  # Pattern detection




