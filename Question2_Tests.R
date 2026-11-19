### Import Subset Sunbird Data ###

sunbird <- read.csv("sunbird_subset.csv")

### Load Library 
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
TailModel <- aov(tail ~ sex * age, data = sunbird)

Anova(TailModel, type = 3) # Tail Model
TailModel

WingModel <- aov(wing ~ sex * age, data = sunbird)
Anova(WingModel, type = 3) # Wing Model
WingModel

### Check Normality Assumptions
shapiro.test(residuals(TailModel))
shapiro.test(residuals(WingModel))

### Plot Normality of Residuals
par(mfrow = c(1, 2))
qqnorm(residuals(TailModel), main = "Tail length")
qqline(residuals(TailModel), col = "red")

qqnorm(residuals(WingModel), main = "Wing Length")
qqline(residuals(WingModel), col = "red")

### Check Equal Variance
leveneTest(tail ~ sex * age, data = sunbird)
leveneTest(wing ~ sex * age, data = sunbird)

### Plot Equal Variances
plot(TailModel, which = 1)

plot(WingModel, which = 1)

### Plot Models
par(mfrow = c(1,1))

# Tail Plot
ggplot(sunbird, aes(x = sex, y = tail, fill = age)) +
  geom_boxplot() +
  xlab("Sex") +
  ylab("Tail Length") +
  scale_x_discrete(labels = c("M" = "Male", "F" = "Female")) +
  labs(fill = "Age Group") +
  scale_fill_discrete(labels = c("adult" = "Adults", "juveniles" = "Juveniles"))

# Wing Plot
ggplot(sunbird, aes(x = sex, y = wing, fill = age)) +
  geom_boxplot() +
  xlab("Sex") +
  ylab("Wing Length") +
  scale_x_discrete(labels = c("M" = "Male", "F" = "Female")) +
  labs(fill = "Age Group") +
  scale_fill_discrete(labels = c("adult" = "Adults", "juveniles" = "Juveniles"))





