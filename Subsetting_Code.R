library(readxl)
library(dplyr)

#reading excel doc, recognize NA as missing values
sunbird_raw <- read_excel("raw_data_sunbirds.xlsx",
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
#counting how many NA values in wing, tail, and tarsus lengths
colSums(is.na(sunbird[, c("wing", "tail", "tarsus")]))

###RQ1 Subsetting
#taking the logs of wing and tail - Used just for robustness check for Q1
q1_robust <- sunbird %>% 
  filter(!is.na(wing), !is.na(tail)) %>% 
  mutate(log_wing = log(wing), log_tail = log(tail))
#filtering adults from q1 - Use for RQ1 MAIN ANALYSIS
q1_adults <- filter(q1, age == "adult")
#filters NA values for tarsus, adds logged tarsus - Used just for robustness check for Q1
q1_tarsus <- q1 %>% filter(!is.na(tarsus)) %>% mutate(log_tarsus = log(tarsus))

###RQ2 Subsetting
#remove NA values from wing - use for RQ2 Wing ANOVA
q2_wing <- filter(sunbird, !is.na(wing))
#remove NA values from tail - use for RQ2 Tail ANOVA
q2_tail <- filter(sunbird, !is.na(tail))

#read counts of all subsets
c(nrow(sunbird), nrow(q1), nrow(q1_adults), nrow(q2_wing), nrow(q2_tail), nrow(q1_tarsus))

#saving the doc
write.csv(sunbird, "sunbird_subset.csv", row.names = FALSE, na = "")



