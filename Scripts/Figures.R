library(pacman)
p_load(ggpubr,ggplot2)

####Linear Regression Analysis#####

ggplot(data=AVG_LAT)+
  geom_smooth(method="lm",level=0.95,aes(YEAR,HAWK_AVG_LAT,col="Sharp-shinned Hawk"))+
  geom_smooth(method="lm",level=0.95,aes(YEAR,PREY_AVG_LAT,col="Prey Species"))+
  scale_color_manual(name="Legend",
                     values=c("Sharp-shinned Hawk"="lightblue",
                              "Prey Species"="lightgreen"))+
  xlab("Time (year)")+
  ylab("Average latitude (°)")+
  theme_bw()

ggplot(data=AVG_LAT)+
  geom_smooth(method="lm",se=F,aes(YEAR,HAWK_AVG_LAT,col="Sharp-shinned Hawk"))+
  geom_smooth(method="lm",se=F,aes(YEAR,PREY_AVG_LAT,col="Prey Species"))+
  geom_point(aes(YEAR,HAWK_AVG_LAT,col="Sharp-shinned Hawk"))+
  geom_point(aes(YEAR,PREY_AVG_LAT,col="Prey Species"))+
  scale_color_manual(name="Legend",
                     values=c("Sharp-shinned Hawk"="lightblue",
                              "Prey Species"="lightgreen"))+
  xlab("Time (year)")+
  ylab("Average latitude (°)")+
  theme_bw()

####LMER FIGRUES####

#Hawks first 5 years
p1<-ggplot(data=hawks_rat_1)+
  geom_boxplot(aes(x=factor(RANGE,levels=c("HAWK_NORTH_RAT","HAWK_MID_RAT","HAWK_SOUTH_RAT")),
                   y=RATIO),
               fill="lightblue")+
  scale_x_discrete(labels=c("HAWK_NORTH_RAT"="North",
                          "HAWK_MID_RAT"="Mid",
                          "HAWK_SOUTH_RAT"="South"))+
  xlab("Latitudinal range (°)")+
  ylab("Hawk body condition (weight / wing chord)")+
  ggtitle("Years 2000-2005")+
  theme_bw()

#Prey first 5 years
p2<-ggplot(data=prey_abund_1)+
  geom_boxplot(aes(x=factor(RANGE,levels=c("PREY_NORTH","PREY_MID","PREY_SOUTH")),
                   y=ABUNDANCE),
               fill="lightgreen")+
  scale_x_discrete(labels=c("PREY_NORTH"="North",
                            "PREY_MID"="Mid",
                            "PREY_SOUTH"="South"))+
  xlab("Latitudinal range (°)")+
  ylab("Average annual prey abundance")+
  ggtitle("Years 2000-2005")+
  theme_bw()

ggarrange(p1,p2)

#hawk last 5 years
p3<-ggplot(data=hawks_rat_2)+
  geom_boxplot(aes(x=factor(RANGE,levels=c("HAWK_NORTH_RAT","HAWK_MID_RAT","HAWK_SOUTH_RAT")),
                   y=RATIO),
               fill="lightblue")+
  scale_x_discrete(labels=c("HAWK_NORTH_RAT"="North",
                            "HAWK_MID_RAT"="Mid",
                            "HAWK_SOUTH_RAT"="South"))+
  xlab("Latitudinal range (°)")+
  ylab("Hawk body condition (weight / wing chord)")+
  ggtitle("Years 2013-2018")+
  theme_bw()

#Prey last 5 years
p4<-ggplot(data=prey_abund_2)+
  geom_boxplot(aes(x=factor(RANGE,levels=c("PREY_NORTH","PREY_MID","PREY_SOUTH")),
                   y=ABUNDANCE),
               fill="lightgreen")+
  scale_x_discrete(labels=c("PREY_NORTH"="North",
                            "PREY_MID"="Mid",
                            "PREY_SOUTH"="South"))+
  xlab("Latitudinal range (°)")+
  ylab("Average annual prey abundance")+
  ggtitle("Years 2013-2018")+
  theme_bw()

ggarrange(p3,p4)