d1<-read.table("student/student-mat.csv",sep=";",header=TRUE)
d2<-read.table("student/student-por.csv",sep=";",header=TRUE)

#students appearing in both datasets
d3<-merge(d1,d2,by=c("school","sex","age","address","famsize","Pstatus","Medu","Fedu","Mjob","Fjob","reason","nursery","internet"))

#print(nrow(d3)) 
#head(d3)
#library(conflicted)
library(tidyverse)
#conflicts_prefer(dplyr::filter)
library(dplyr)
library(ggplot2)
install.packages(reshape2)
library(reshape2)  

d32<- d3 %>%
  subset(G3.x != 0 & G3.y != 0)
shrunken_d32 <- d32 %>%
  select(traveltime.x, studytime.x, G1.x, G1.y, G2.x, G2.y, G3.x, G3.y)
shrunken_d32 <- shrunken_d32 %>% rename("Math" = "G3.x", "Portugese" = "G3.y")
#(shrunken_d32)


shrunken_d32 %>% pivot_longer(c(Math, Portugese)) %>%
  ggplot(aes(x=name,y=value)) +
  geom_boxplot() + ggtitle("Comparing final grades in Math vs. Portugese by travel time") + facet_wrap(~ traveltime.x) + labs(x = "Subject", y = "score (0-20)", dictionary = c(G3.x = "Math", G3.y = "Portugese", traveltime.x = "Travel Time"))

shrunken_d32 %>%
  group_by(traveltime.x) %>%
  summarise(ave_math = mean(Math), ave_port = mean(Portugese), med_math = median(Math), med_port = median(Portugese), sd_math = sd(Math), sd_port = sd(Portugese))

