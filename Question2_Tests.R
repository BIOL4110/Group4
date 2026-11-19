### Import Subset Sunbird Data ###

sunbird <- read.csv("GitHub/Group4/Data/sunbird_subset.csv")

### Load Library ###
library(dplyr)
library(ggplot2)
library(car)

### Set categorical predictors
sunbird$sex <- factor(sunbird$sex, levels = c("M", "F"))
sunbird$age <- factor(sunbird$age, levels = c("adult", "juvenile"))

### Set contrasts
contrasts(sunbird$sex) <- contr.sum(2)
contrasts(sunbird$age) <- contr.sum(2)

### Run Two-Way Anova
model <- aov(tail ~ sex * age, data = sunbird)
Anova(model, type = 3)
 

model2 <- aov(wing ~ sex * age, data = sunbird)
Anova(model2, type = 3)

### Check Assumptions
shapiro.test(residuals(model))
shapiro.test(residuals(model2))

