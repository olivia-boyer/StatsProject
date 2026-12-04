library(tidyverse)
#conflicts_prefer(dplyr::filter)
library(dplyr)
library(ggplot2)


d32<- d3 %>%
  subset(G3.x != 0 & G3.y != 0)
shrunken_d32 <- d32 %>%
  select(traveltime.x, studytime.x, G1.x, G1.y, G2.x, G2.y, G3.x, G3.y)
shrunken_d32 <- shrunken_d32 %>% rename("Math" = "G3.x", "Portugese" = "G3.y")
