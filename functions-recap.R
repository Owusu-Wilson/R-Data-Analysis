# Gather Information
# height (m), weight(kg)

# Grouping Crieteria

#Underweight < 18.5
#Healthy Weight =18.5 <25
# Overweight = 25  <30
# Obesity >30



# find its category

patient_height <- runif(1000, 1.65, 1.8)
patient_weight <- runif(1000, 40, 100)
patient_gender <- sample(c("Male", "Female"), size = 1000, replace = TRUE)

df <- data.frame(height=patient_height, weight=patient_weight, gender=patient_gender)
View(df)


# calculate the bmi

calculate_BMI <- function(height, weight){
  if (height <= 0){
    stop('Height should be greater that zero')
  }
  if (weight <=0){
    stop('Weight should be greater than zero')
  }
  bmi <- weight / (height ^ 2)
  return (round(bmi, 1))
}
calculate_BMI(1.6, 45)



# Categorize BMI 1
categorize_BMI <- function(bmi) {
  category <- ifelse(bmi < 18.5, "Underweight",
                     ifelse(bmi < 25, "Healthy Weight",
                            ifelse(bmi < 30, "Overweight", "Obesity")))
  return(category)
}


df$bmi <- mapply(calculate_BMI, df$height, df$weight)

df$category <- mapply(categorize_BMI, df$bmi)
#=====================================================


# Categorize BMI 2 
categorize_BMI <- function(bmi) {
  # convert bmi into a code (1–4)
  code <- findInterval(bmi, c(-Inf, 18.5, 25, 30, Inf))
  
  # map the code to category
  category <- switch(code,
                     "Underweight",
                     "Healthy Weight",
                     "Overweight",
                     "Obesity"
  )
  return(category)
}


#==============================================
str(df)
df$category <- as.factor(df$category)
df$gender <- as.factor(df$gender)

table(df$category, df$gender)





