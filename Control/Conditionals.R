patient_names <- c('John', 'Brine', 'Ivy', 'Awal')
temps <- c(36.8, 37.9, 37.5, 38.6)
continent_codes <- c('AF', 'AS', 'AF', 'EU')

df <- data.frame(
  name=patient_names,
  temp = temps,
  cont_code = continent_codes
)

df$country <- 'Sudan'

df$temp_status <- ifelse(df$temp >= 37.5, 'FABRILE', 'AFABRILE')

df

continent_code <- "AF"

df$continent <- switch(df$cont_code,
                AF = 'Africa',
                EU = 'Europe',
                AM = 'America',
                AN = 'Antartica',
                AS = 'Asia',
                AU = 'Australia',
                'None'
                    )
df


df$continent <- sapply(df$cont_code, function(code) {
  switch(code,
         AF = "Africa",
         EU = "Europe",
         AM = "America",
         AN = "Antarctica",
         AS = "Asia",
         AU = "Australia",
         "None")
})

df

