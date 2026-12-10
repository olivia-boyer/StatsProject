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


#MathEnvReg <- lm(formula =  Math ~ as.factor(Fedu) + sex + age + address + famsize + Pstatus + as.factor(Mjob) + as.factor(Fjob) + nursery + guardian.x + as.factor(famrel.x) + as.factor(Medu) + traveltime.x + famsup.x + internet + health.x, data = d32)
#PortEnvReg <- lm(formula =  Portugese ~ as.factor(Fedu) + sex + age + address + famsize + Pstatus + as.factor(Mjob) + as.factor(Fjob) + nursery + guardian.y + as.factor(famrel.y) + as.factor(Medu) + traveltime.y + famsup.y + internet + health.y, data = d32)
#MathSelfReg <- lm(formula = Math ~ studytime.x + as.factor(reason) + paid.x + activities.x + as.factor(freetime.x) + as.factor(goout.x) + absences.x + failures.x + higher.x + romantic.x + Walc.x + Dalc.x, data = d32)
#PortSelfReg <- lm(formula = Portugese ~ studytime.y + as.factor(reason) + paid.y + activities.y + as.factor(freetime.y) + as.factor(goout.y) + absences.y + failures.y + higher.y + romantic.y + Walc.y + Dalc.y, data = d32)
MathEnvReg <- lm(Math ~ as.factor(Medu) + as.factor(Fedu) + traveltime.x + sex + internet, d32)
PortEnvReg <- lm(Portugese ~ as.factor(Medu) + as.factor(Fedu) + traveltime.x + sex + internet, d32)
MathSelfReg <- lm(Math ~ studytime.x + as.factor(failures.x) + higher.x + romantic.x + Walc.x + Dalc.x, d32)
PortSelfReg <- lm(Portugese ~ studytime.x + as.factor(failures.x) + higher.x + romantic.x + Walc.x + Dalc.x, d32)

plot(MathEnvReg)
plot(PortEnvReg)
plot(MathSelfReg)
plot(PortSelfReg)
summary(MathEnvReg) #R^2 adj = 0.05583, p-value = 0.001548, strongest factor is sexM with 0.8729 slope and p-value 0.0129

summary(PortEnvReg)  #R^2 adj = 0.07143, p-value = 0.001969. strongest factor is sexM with -1.1153 slope and p-value 5.66e-5

summary(MathSelfReg) #R^2 adj = 0.09487, p-value = 1.861e-06, strongest factor was past failure, with the stronges predictor being 2 past failures that had slo of -4.0773 and p-value 0.000767

summary(PortSelfReg) #R^2 adj = 0.2444, p-value = 2.2e-16, strongest factos were 1: 1 past failure- -2.5134 slope 1.15e-07, and second was interest in higher education with slope 2.72599 and p-value 0.000557


#multiple regression on all variables- investigate whats going on with medu and fedu
# eliminate ones with high r^2 values- only keep once with significance to get better fit
# use anova to compare the 4 models
#determine conclusions based on this
