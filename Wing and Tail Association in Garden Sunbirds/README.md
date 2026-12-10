#Group 4 -Project Overview

LINK TO FINAL REPORT []

We looked at the individual measurements of Garden Sunbirds from Indonesia to ask two questions:

Q1: Scaling - Does tail length scale in proportion to wing length, and is the scaling the same in males and females?
+ We used a standarized major axis (SMA) regression on log-transformed data for adult birds, and an ANCOVA as a 2nd test of sex differences.
+ H0: isometry (slope = 1), H1: positive allometry (slope > 1). H2: negative allometry (slope < 1)

Q2: Sex and Age - Do sex and age class affect wing and tail length, and does the sex difference depend on the age class? 
+ We used a two-way ANOVA (sex x age) for each trait

DATA
Our data came from the AVONET database, containing morphological, ecological, and geographical traits for all birds.

Tobias, J. A., et al. (2022). AVONET: morphological, ecological, and geographical data for all birds. Ecology Letters, 25, 581-597.https://doi.org/10.1111/ele.13898 

We used individual-level records for Cinnyris jugularis (338 individuals with 26 measured variables). We kept only birds from Indonesia with a recorded sex (323 birds). Q1 uses the 213 adults with both wing and tail length. Q2 uses birds of both age classes, 313 with wing length, and 231 with tail length.

Our data dictionary, data_dictionary.csv, describes all the columns in the raw files, the cleaned file, and each analysis dataset.

The garden sunbird file containing all variables is sunbird_raw.csv, and located in the data folder. This subset comes from the original dataset, and has filtered individuals to only include rows where the Species1_BirdLife = Cinnyris jugularis.The original AVONET database with all individuals contains over 90,000 rows, so I would recommend opening our subset with only Garden Sunbird measurements. 

REPOSITORY STRUCTURE

Wing and Tail Association in Garden Sunbirds
|
|-- README.md
|-- team_agreement.md
|
|-- Data/
|   |-- sunbird_raw.csv
|   |-- sunbird_subset.csv
|
|--Docs/
|  |-- data_dictionary.csv
|  |-- BIOL4110 - Group 4 Final Report++++++++++++++++
|
|--Output/
|  |-- DiagPostAssumptionsQ1.png
|  |-- Q1 - Fig 1.png
|  |-- Q1 - Fig2.png
|
|--Scripts/
|  |-- Subset_Q1Analysis.R


PACKAGES
readxl()
dplyr()
smatr()
car()
ggplot2()
patchwork

RUNNING THE ANALYSIS
1. Download the required packages and the sunbird_raw 
