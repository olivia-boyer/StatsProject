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
d32 <- d32 %>%
rename("Math" = "G3.x", "Portugese" = "G3.y")

#some plots jsut to visualize for myself
ggplot(shrunken_d32, aes(x = traveltime.x, y = Math)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = studytime.x, y = Math)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = traveltime.x, y = Portugese)) + geom_point() + geom_smooth()
ggplot(shrunken_d32, aes(x = studytime.x, y = Portugese)) + geom_point() + geom_smooth()

MathEnvReg <- lm(formula =  Math ~ Fedu + Medu + traveltime.x + famsup.x + internet + health.x, data = d32)
PortEnvReg <- lm(formula =  Portugese ~ Fedu + Medu + traveltime.y + famsup.y + internet + health.y, data = d32)
MathSelfReg <- lm(formula = Math ~ studytime.x + failures.x + higher.x + romantic.x + Walc.x + Dalc.x, data = d32)
PortSelfReg <- lm(formula = Portugese ~ studytime.y + failures.y + higher.y + romantic.y + Walc.y + Dalc.y, data = d32)
summary(MathEnvReg)
summary(PortEnvReg)
summary(MathSelfReg)
summary(PortSelfReg)
