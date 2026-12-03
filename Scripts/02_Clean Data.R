library(pacman)
p_load(ggplot2,tidyverse,scales,lubridate)
####Cleaning data initial####

# Filters all unnecessary columns
raw_filter <- raw |> select(LOC, STA, STATION, SPEC, AGE, SEX, WEIGHT, DATE,WNG)

# creates list of all unique names for this column
names <- unique(raw$SPEC)

###Add family column####
#note: SSSH are sharp shinned hawks (selected) labeled as the respective family
#note cont: the rest of species selected and grouped by family
raw_filter2 <- left_join(raw_filter, 
                         family_ref, 
                         by = "SPEC",
                         copy = FALSE,
                         suffix = c(".x", ".y"),
                         keep = FALSE,
                         na_matches = "na") 

###Add latitude and longitude columns####
loc_filter <- location_data |> select(STATION, DECLAT, DECLNG)

raw_filter3 <- left_join(raw_filter2, 
                         loc_filter, 
                         by = "STATION",
                         copy = FALSE,
                         suffix = c(".x", ".y"),
                         keep = FALSE,
                         na_matches = "na")

###Set time period####

# Convert character column to Date class
raw_filter3$DATE <- as.Date(raw_filter3$DATE)

# Separates into months 
lubridate::month(raw_filter3$DATE)

# Filter for June to August: Months 6, 7, and 8
season_filter_summer <- raw_filter3 |> 
  filter(month(DATE) >= 6 & month(DATE) <= 8)

# Filter for December to February: Months 12, 1, and 2
season_filter_winter <- raw_filter3 |>  
  filter(month(DATE) %in% c(12, 1, 2))

raw_filter4 <- raw_filter3 |> 
  # Extract year and month into their own columns
  mutate(
    YEAR  = year(DATE),
    MONTH = month(DATE, label = TRUE, abbr = FALSE) # "May", "June", etc.
  ) |> 
  # Keep only the four months you care about
  filter(MONTH %in% c("May", "June", "July", "August"))  

raw_filter4<-raw_filter4 |> 
  mutate(RAT=WEIGHT/WNG) |> 
  filter(DECLAT<70,
         DECLNG<999) #removing long/lat values that should not exist

####Exploratory plot####
#this step can be skipped: large data set for plotting, make take a while 
ggplot(raw_filter3, aes(DATE, DECLAT)) +
  geom_point() +
  ylim(25, 70) +
  facet_wrap(~ FAMILY) 