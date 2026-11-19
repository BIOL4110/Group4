### SUNBIRD PROJECT - SUBSETTING DATA + Q1 ANALYSES
library(readxl)
library(dplyr)
library(ggplot2)
library(smatr)
library(tidyverse)
library(car)

###SUBSETTING
#reading excel doc, recognize NA and "" as missing values
sunbird_raw <- read_excel("Group Project/Data/raw_data_sunbirds.xlsx",
                          na = c("", "NA"))
#checking the complete number of individuals in Raw Data - 338 birds total
nrow(sunbird_raw) 

#filter out unsexed birds and birds not in Indonesia
sunbird <- sunbird_raw %>% 
  mutate(excel_row = row_number() + 1) %>% 
  filter(Country_WRI == "Indonesia", Sex %in% c("M", "F")) %>% 
           transmute(excel_row,
                     sex = factor(Sex),
                     age = factor(Age, levels = c(0,1), labels = c("adult", "juvenile")),
                     wing = as.numeric(Wing.Length),
                     tail = as.numeric(Tail.Length),
                     tarsus = as.numeric(Tarsus.Length))
#checking subset data - 323 birds
nrow(sunbird)
#counting how many NA values in wing, tail, and tarsus lengths - important as these have to be filtered out
colSums(is.na(sunbird[, c("wing", "tail", "tarsus")]))

###RQ1 Subsetting
#taking the logs of wing and tail - builds q1_adults

q1 <- sunbird %>%
  filter(!is.na(wing), !is.na(tail)) %>%
  mutate(log_wing = log(wing), log_tail = log(tail))
nrow(q1)  #231 birds
#filtering adults from q1 - Use for RQ1 MAIN ANALYSIS
q1_adults <- filter(q1, age == "adult")
nrow(q1_adults) #213 birds

###RQ2 Subsetting
#remove NA values from wing - use for RQ2 Wing ANOVA
q2_wing <- filter(sunbird, !is.na(wing))
#remove NA values from tail - use for RQ2 Tail ANOVA
q2_tail <- filter(sunbird, !is.na(tail))

#saving the clean subset
write.csv(sunbird, "sunbird_subset.csv", row.names = FALSE, na = "")

#Plotting adults only
log_tail_wing <- ggplot(q1_adults, aes(log_wing, log_tail, colour = sex)) + geom_point(alpha = 0.6) +
  geom_smooth(method = 'lm', se = TRUE) +
  labs(x = "log(wing length)", y = "log(tail length)", color = "Sex")
log_tail_wing

##SMA CODE - Q1 - tail scaling with wing
#overall slope, testing slope = 1 (isometry)
sma_all <- sma(log_tail ~ log_wing, data = q1_adults, slope.test = 1)
summary(sma_all)
sma_all

#SMA for sex scaling - do slopes differ between sexes?
sma_sex <- sma(log_tail ~ log_wing * sex, data = q1_adults)
summary(sma_sex)
sma_sex

#checks elevation - looks at y-intercept
sma_sex_elev <- sma(log_tail ~ log_wing + sex, data = q1_adults)
summary(sma_sex_elev)
sma_sex_elev

#ANCOVA
#do slopes differ between sexes?
m1 <- lm(log_tail ~ log_wing * sex, data = q1_adults)
anova(m1)

#does elevation differ?
m2 <- lm(log_tail ~ log_wing + sex, data = q1_adults)
anova(m2)

#check assumptions on m2
#producing 4 diagnostic plots to screen the 2nd ANCOVA
par(mfrow = c(2,2)); plot(m2)
#assumptions testing
shapiro.test(resid(m2))
leveneTest(log_tail ~ sex, data = q1_adults)



