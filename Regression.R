library(tidyverse)
#conflicts_prefer(dplyr::filter)
library(dplyr)
library(ggplot2)

#creating the data table
d1<-read.table("student/student-mat.csv",sep=";",header=TRUE)
d2<-read.table("student/student-por.csv",sep=";",header=TRUE)

d3<-merge(d1,d2,by=c("school","sex","age","address","famsize","Pstatus","Medu","Fedu","Mjob","Fjob","reason","nursery","internet"))
d32<- d3 %>%
  subset(G3.x != 0 & G3.y != 0)
shrunken_d32 <- d32 %>%
  select(traveltime.x, studytime.x, G1.x, G1.y, G2.x, G2.y, G3.x, G3.y)
shrunken_d32 <- shrunken_d32 %>% rename("Math" = "G3.x", "Portugese" = "G3.y")

#some plots jsut to visualize for myself
ggplot(shrunken_d32, aes(x = traveltime.x, y = Math)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = studytime.x, y = Math)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = traveltime.x, y = Portugese)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = studytime.x, y = Portugese)) + geom_point() + geom_smooth()
