d1<-read.table("student/student-mat.csv",sep=";",header=TRUE)
d2<-read.table("student/student-por.csv",sep=";",header=TRUE)

#students appearing in both datasets
d3<-merge(d1,d2,by=c("school","sex","age","address","famsize","Pstatus","Medu","Fedu","Mjob","Fjob","reason","nursery","internet"))

#print(nrow(d3)) 
#head(d3)
#library(conflicted)
library(tidyverse)
#conflicts_prefer(dplyr::filter)

