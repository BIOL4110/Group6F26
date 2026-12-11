Species Code List can be found [here](https://www.birdpop.org/docs/misc/Alpha_codes_tax.pdf)

Data frames and variables:

raw: raw banding data
family_ref: family reference data
location_data: maps station data
raw_filter: data with unnecessary columns removed
raw_filter2: filtered data with family information joined (FAMILY column)
loc_filter: filters station data to just lat and lon for each station
raw_filter3: filtered data with latitude and longitude joined
raw_filter4: filtered data with year and month extracted into separate columns and RAT column added (Ratio of weight/wing chord length)

Hawk_avg: Average latitude for hawks
Prey_avg: Average latitude for prey
AVG_LAT: Both combined into one dataset for analysis

model1: linear model (LM) of sharp-shinned hawks vs latitude
model2: LM of prey species vs latitude
model3: LM of sharp-shinned hawks vs prey 

Range_determine: lists all latitude points of hawks to determine range

hawk_north_1: data filtered for sharp-shinned hawks in first 5 years in north range
hawk_mid_1: data filtered for sharp-shinned hawks in first 5 years in mid range
hawk_south_1: data filtered for sharp-shinned hawks in first 5 years in south range
prey_north_1: data filtered for prey species in first 5 years in north range
prey_mid_1: data filtered for prey species in first 5 years in mid range
prey_south_1: data filtered for prey species in first 5 years in south range
hawks_rat_1: filtered hawk data for first 5 years combined into one dataframe
prey_abund_1: filtered prey data for first 5 years combined into one dataframe
df_1: hawks_rat_1 with column titles changed for merging
df_1_rescaled: df_1 rescaled to fit linear mixed effects model (LMM)
model4: LMM of abundance between hawks and prey

hawk_north_2: data filtered for sharp-shinned hawks in last 5 years in north range
hawk_mid_2: data filtered for sharp-shinned hawks in last 5 years in mid range
hawk_south_2: data filtered for sharp-shinned hawks in last 5 years in south range
prey_north_2: data filtered for prey species in last 5 years in north range
prey_mid_2: data filtered for prey species in last 5 years in mid range
prey_south_2: data filtered for prey species in last 5 years in south range
hawks_rat_2: filtered hawk data for last 5 years combined into one dataframe
prey_abund_2: filtered prey data for last 5 years combined into one dataframe
df_2: column titles changed for merging
df_2_rescaled: df_1 rescaled to fit LMM model
model5: LMM of abundance between hawks and prey

p1: boxplot of hawks for first 5 years
p2: boxplot of prey for first 5 years
p3: boxplot of hawks for last 5 years
p4: boxplot of prey for last 5 years

Maps database codes and structures can be found [here](https://github.com/BIOL4110/Group6F26/blob/main/Data/Raw/MAPS_data_download_2026-10-22%2011-34-56/www/MAPS-database-codes-and-structures.pdf)
