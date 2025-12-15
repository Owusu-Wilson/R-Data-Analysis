df <- read.csv('data.csv')

View(df )


unique(df['COUNTRY'])

xtabs(~ COUNTRY + GENDER, data = df)
xtabs(~ COUNTRY +AGE, data = df)

