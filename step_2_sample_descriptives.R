library(tidyverse)
library(here)

#Load Dataset (semicolon-delimited CSV file)
df_dataset_all <- read_csv2(here("data", "BTPS_all_data.csv"), show_col_types = FALSE)

#Sample Demographics (N = 304 with no missing values)

#Age
print("Age")
print(summary(df_dataset_all$age))
print(sd(df_dataset_all$age))

#Gender (0 = Female, 1 = Male, 2 = Non-binary)
gender_labeled <- factor(df_dataset_all$gender, levels = c(0, 1, 2), labels = c("Female", "Male", "Non-binary"))

print("Gender")
print(table(gender_labeled))
print(round(prop.table(table(gender_labeled)) * 100, 1))

#Occupation (1 = Employed, 2 = Students, 0 and 3 = Other)
job_labeled <- factor(df_dataset_all$job, levels = c(1, 2, 0, 3), labels = c("Employed", "Students", "Other", "Other"))

print("Occupation")
print(table(job_labeled))
print(round(prop.table(table(job_labeled)) * 100, 1))




