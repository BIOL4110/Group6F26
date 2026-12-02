library(pacman)
p_load(ggplot2,tidyverse,performance,see)
####Prepare data####

#hawks
Hawk_avg<-raw_filter4 |> 
  select(YEAR,DECLAT,SPEC) |> #select variables
  filter(SPEC=="SSHA") |> #filter species/family
  group_by(YEAR) |> 
  summarise(HAWK_AVG_LAT=mean(DECLAT,na.rm=T),.groups="drop")

#prey (all species)
Prey_avg<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae")) |> #filter species/family
  group_by(YEAR) |> 
  summarise(PREY_AVG_LAT=mean(DECLAT,na.rm=T),.groups="drop")

#join into one data set for analysis/plotting
AVG_LAT<-Hawk_avg |> 
  full_join(Prey_avg,by="YEAR")


####Linear regression analysis####
#Plot data to check for model

#hawk
ggplot(AVG_LAT)+
  geom_point(aes(YEAR,HAWK_AVG_LAT))

#prey
ggplot(AVG_LAT)+
  geom_point(aes(YEAR,PREY_AVG_LAT))

#models
#Hawk vs LAT 
model1<-lm(HAWK_AVG_LAT~YEAR,data=AVG_LAT)
summary(model1)
confint(model1)

#verify fit of model 
check_model(model1)

#Prey vs LAT 
model2<-lm(PREY_AVG_LAT~YEAR,data=AVG_LAT)
summary(model2)
confint(model2)

#verify fit of model 
check_model(model2)

#Hawk vs Prey 
model3<-lm(HAWK_AVG_LAT~PREY_AVG_LAT,data=AVG_LAT)
summary(model3)
confint(model3)

#verify fit of model 
check_model(model3)