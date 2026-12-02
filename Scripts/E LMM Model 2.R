library(pacman)
p_load(ggplot2,tidyverse,lme4,lmerTest,performance,see)

max(raw_filter4$YEAR) #identify last year

#####Filter data for last 5 years####

hawk_north_2<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2013:2018, #filter yr and species
         DECLAT <=59.51389, #set lat range 
         DECLAT >=50.0163,
         RAT>0)|> 
  mutate(HAWK_NORTH_RAT=RAT) |> 
  select(YEAR,HAWK_NORTH_RAT,AGE,SEX,DECLAT)

hawk_mid_2<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2013:2018, #filter yr and species
         DECLAT <=50.0163, #set lat range 
         DECLAT >=40.51871,
         RAT>0) |> 
  mutate(HAWK_MID_RAT=RAT) |> 
  select(YEAR,HAWK_MID_RAT,AGE,SEX,DECLAT)


hawk_south_2<-raw_filter4 |> 
  select(RAT,YEAR,SPEC,DECLAT,AGE,SEX) |> #select tested variables
  filter(SPEC=="SSHA",
         YEAR%in%2013:2018, #filter yr and species
         DECLAT <=40.51871, #set lat range 
         DECLAT >=31.02112,
         RAT>0)|>
  mutate(HAWK_SOUTH_RAT=RAT) |> 
  select(YEAR,HAWK_SOUTH_RAT,AGE,SEX,DECLAT)


prey_north_2<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2013:2018, #filter yr and species
    DECLAT <=59.51389, #set lat range 
    DECLAT >=50.0163,) |> 
  group_by(YEAR) |> 
  mutate(PREY_NORTH=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_NORTH,DECLAT)

prey_mid_2<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2013:2018, #filter yr and species
    DECLAT <=50.0163, #set lat range 
    DECLAT >=40.51871) |> 
  group_by(YEAR) |> 
  mutate(PREY_MID=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_MID)

prey_south_2<-raw_filter4 |> 
  select(YEAR,DECLAT,FAMILY) |> #select variables
  filter(FAMILY %in% c(
    "Parulidae",
    "Paridae",
    "Passerellidae",
    "Troglodytidae",
    "Regulidae",
    "Muscicapidae",
    "Fringillidae"),
    YEAR%in%2013:2018, #filter yr and species
    DECLAT <=40.51871, #set lat range 
    DECLAT >=31.02112) |> 
  group_by(YEAR) |> 
  mutate(PREY_SOUTH=mean(n(),na.rm=T),.groups="drop") |> 
  select(YEAR,PREY_SOUTH)

#combine filtered data into one dataframe
hawks_rat_2<-bind_rows(hawk_north_2,hawk_mid_2,hawk_south_2) 
hawks_rat_2<-hawks_rat_2 |> 
  pivot_longer(cols=c(HAWK_NORTH_RAT,HAWK_MID_RAT,HAWK_SOUTH_RAT),
               names_to="RANGE",
               values_to="RATIO",
               values_drop_na=T)


prey_abund_2<-bind_rows(prey_north_2,prey_mid_2,prey_south_2) 
prey_abund_2<-prey_abund_2 |> 
  pivot_longer(cols=c(PREY_NORTH,PREY_MID,PREY_SOUTH),
               names_to="RANGE",
               values_to="ABUNDANCE",
               values_drop_na=T)

#view data 
#hawks
ggplot(data=hawks_rat_2)+
  geom_boxplot(aes(x=RANGE,y=RATIO))

#prey
ggplot(data=prey_abund_1)+
  geom_boxplot(aes(x=RANGE,y=ABUNDANCE))

####Analysis for last 5 years####

df_2<-hawks_rat_2 |> #change col titles to overlap merge as possible
  mutate(RANGE_JOIN=case_when( 
    RANGE=="HAWK_NORTH_RAT"~"PREY_NORTH",
    RANGE=="HAWK_MID_RAT"~"PREY_MID",
    RANGE=="HAWK_SOUTH_RAT"~"PREY_SOUTH"
  )) 

df_2<-df_2 |> 
  left_join(prey_abund_2 |> 
              distinct(YEAR,RANGE,.keep_all=T),
            by=c("YEAR","RANGE_JOIN"="RANGE")) |> 
  select(YEAR,AGE,SEX,RANGE,RATIO,ABUNDANCE)

df_2_rescaled<-df_2 |> 
  mutate(ABUNDANCE2=ABUNDANCE/10000)

#run model 
model5<-lmer(RATIO~ABUNDANCE2+(1|AGE)+(1|SEX),data=df_2_rescaled)
summary(model5)
confint(model5)

#verify fit of model
check_model(model4)