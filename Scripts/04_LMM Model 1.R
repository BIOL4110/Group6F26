library(pacman)
p_load(ggplot2,tidyverse,lme4,lmerTest,performance,see)
####Set ranges####

min(raw_filter4$YEAR) #identify first year

#determine hawks Southern most, northern most and middle points
range_determine<-raw_filter4 |> 
  select(SPEC,DECLAT) |> 
  filter(SPEC=="SSHA")

min(range_determine$DECLAT)
max(range_determine$DECLAT)

59.51389-31.02111
28.49278/3

#Northern lat range
59.51389-9.497593
#59.51389 - 50.0163

#Mid lat range
50.0163-9.497593
#50.0163-40.51871

#Southern lat range
40.51871-9.497593
#40.51871-31.02112

#####Filter data for first 5 years####

hawk_north_1<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2000:2005, #filter yr and species
         DECLAT <=59.51389, #set lat range 
         DECLAT >=50.0163,
         RAT>0)|> 
  mutate(HAWK_NORTH_RAT=RAT) |> 
  select(YEAR,HAWK_NORTH_RAT,AGE,SEX,DECLAT)

hawk_mid_1<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2000:2005, #filter yr and species
         DECLAT <=50.0163, #set lat range 
         DECLAT >=40.51871,
         RAT>0) |> 
  mutate(HAWK_MID_RAT=RAT) |> 
  select(YEAR,HAWK_MID_RAT,AGE,SEX,DECLAT)


hawk_south_1<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2000:2005, #filter yr and species
         DECLAT <=40.51871, #set lat range 
         DECLAT >=31.02112,
         RAT>0)|>
  mutate(HAWK_SOUTH_RAT=RAT) |> 
  select(YEAR,HAWK_SOUTH_RAT,AGE,SEX,DECLAT)


prey_north_1<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2000:2005, #filter yr and species
    DECLAT <=59.51389, #set lat range 
    DECLAT >=50.0163,) |> 
  group_by(YEAR) |> 
  mutate(PREY_NORTH=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_NORTH,DECLAT)

prey_mid_1<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2000:2005, #filter yr and species
    DECLAT <=50.0163, #set lat range 
    DECLAT >=40.51871) |> 
  group_by(YEAR) |> 
  mutate(PREY_MID=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_MID)

prey_south_1<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2000:2005, #filter yr and species
    DECLAT <=40.51871, #set lat range 
    DECLAT >=31.02112) |> 
  group_by(YEAR) |> 
  mutate(PREY_SOUTH=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_SOUTH)

#combine filtered data into one dataframe
hawks_rat_1<-bind_rows(hawk_north_1,hawk_mid_1,hawk_south_1) 
hawks_rat_1<-hawks_rat_1 |> 
  pivot_longer(cols=c(HAWK_NORTH_RAT,HAWK_MID_RAT,HAWK_SOUTH_RAT),
               names_to="RANGE",
               values_to="RATIO",
               values_drop_na=T)


prey_abund_1<-bind_rows(prey_north_1,prey_mid_1,prey_south_1) 
prey_abund_1<-prey_abund_1 |> 
  pivot_longer(cols=c(PREY_NORTH,PREY_MID,PREY_SOUTH),
               names_to="RANGE",
               values_to="ABUNDANCE",
               values_drop_na=T)

#view data 
#hawks
ggplot(data=hawks_rat_1)+
  geom_boxplot(aes(x=RANGE,y=RATIO))

#prey
ggplot(data=prey_abund_1)+
  geom_boxplot(aes(x=RANGE,y=ABUNDANCE))

####Analysis for first 5 years####

df_1<-hawks_rat_1 |> #change col titles to overlap merge as possible
  mutate(RANGE_JOIN=case_when( 
    RANGE=="HAWK_NORTH_RAT"~"PREY_NORTH",
    RANGE=="HAWK_MID_RAT"~"PREY_MID",
    RANGE=="HAWK_SOUTH_RAT"~"PREY_SOUTH"
  )) 

df_1<-df_1 |> 
  left_join(prey_abund_1 |> 
              distinct(YEAR,RANGE,.keep_all=T),
            by=c("YEAR","RANGE_JOIN"="RANGE")) |> 
  select(YEAR,AGE,SEX,RANGE,RATIO,ABUNDANCE)

df_1_rescaled<-df_1 |> 
  mutate(ABUNDANCE1=ABUNDANCE/10000)

#run lmer
#removed random effect age due to 0 variance 

model4<-lmer(RATIO~ABUNDANCE1+(1|SEX),data=df_1_rescaled)
summary(model4)
confint(model4)

#verify fit of model
check_model(model4) 

