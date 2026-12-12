#Group 4 -Project Overview

LINK TO FINAL REPORT [https://github.com/BIOL4110/Group4/blob/main/Wing%20and%20Tail%20Association%20in%20Garden%20Sunbirds/Report/Biol4110%20-%20Group%204%20Final%20Report.pdf]

We looked at the individual measurements of Garden Sunbirds from Indonesia to ask two questions:

Q1: Scaling - Does tail length scale in proportion to wing length, and is the scaling the same in males and females?
+ We used a standarized major axis (SMA) regression on log-transformed data for adult birds, and an ANCOVA as a 2nd test of sex differences.
+ H0: isometry (slope = 1), H1: positive allometry (slope > 1). H2: negative allometry (slope < 1).

Q2: Sex and Age - Do sex and age class affect wing and tail length, and does the sex difference depend on the age class? 
+ We used a two-way ANOVA (sex x age) for each trait.

DATA
Our data came from the AVONET database, containing morphological, ecological, and geographical traits for all birds.

Tobias, J. A., et al. (2022). AVONET: morphological, ecological, and geographical data for all birds. Ecology Letters, 25, 581-597. https://doi.org/10.1111/ele.13898 

We used individual-level records for Cinnyris jugularis (338 individuals with 26 measured variables). We kept only birds from Indonesia with a recorded sex (323 birds). Q1 uses the 213 adults with both wing and tail length. Q2 uses birds of both age classes, 313 with wing length, and 231 with tail length.

Our data dictionary, data_dictionary.csv, describes all the columns in the raw files, the cleaned file, and each analysis dataset.

The AVONET database file is named AVONET_database.csv, containing over 90,000 individual birds of thousands of species worldwide. After filtering the dataset to only contain Garden Sunbirds (Cinnyris jugularis; noted by their AVONET species ID = AVIBASE-CBE7EC40), the new raw garden sunbird subset files is named sunbird_raw.csv. Finally, sunbird.csv is the final dataset used for our analyses, containing sexed birds of both age classes (adults and juveniles) and recorded in Indonesia.


## Project Directory Structure

```text
.
├── README.md
├── team_agreement.md
├── Data/
│   ├── AVONET_database.xlsx
│   ├── AVONET_database.csv
│   ├── sunbird.csv
│   └── sunbird_raw.csv
├── Docs/
│   └── data_dictionary.csv
├── Output/
│   ├── DiagPostAssumptionsQ1.png
│   ├── Q1 - Fig 1.png
│   ├── Q1 - Fig2.png
│   ├── Q2_QQ.png
│   ├── Q2_Tail_Sex.png
│   └── Q2_Wing_Sex.png
├── Scripts/
│   ├── Question2_Test.R
│   └── Subset_Q1Analysis.R
└── Report/
```

PACKAGES
readxl()
dplyr()
smatr()
car()
ggplot2()
patchwork

RUNNING THE ANALYSIS

1. Download the required packages and the AVONET_database.xlsx file. 

2. Run the scripts and setwd() to where downloaded AVONET_database.xlsx file is held.

3. Run the Subset_Q1Analysis.R file, it will create the sunbird.csv dataset needed for all analysis. This script will run the analyses needed for Q1 (SMA and ANCOVA). This script will also create two figures, one for Tail vs Wing length association in adult garden sunbirds and one for the comparison of wing and tail length association between males and females. An additional plot will be created with the diagnostic plots.

4. Run the Question2_Tests.R, 3 figures will be created. A Q-Q plot for both Wing and tail and two boxplots, one for tail vs sex and one for wing vs sex.
