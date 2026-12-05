library(tidyverse)
library(psych)
library(here)

#Load Datasets (semicolon-delimited CSV files)
df_dataset_val1 <- read_csv2(here("data", "BTPS_validity_data1_scored.csv"), show_col_types = FALSE)
df_dataset_val2 <- read_csv2(here("data", "BTPS_validity_data2_scored.csv"), show_col_types = FALSE)


#Form A (N = 153) - TPQue5

#(Convert tpq 24 to numeric as it contains a text missing value from Excel)
df_dataset_val1$tpq24 <- as.numeric(df_dataset_val1$tpq24)

#Extraversion
m_extrv <- round(mean(df_dataset_val1$extrv), 1)
sd_extrv <- round(sd(df_dataset_val1$extrv), 1)
a_extrv <- round(psych::alpha(df_dataset_val1[, c("tpq1", "tpq9", "tpq10", "tpq11", "tpq22", "tpq23", "tpq24", "tpq37", "tpq38", "tpq39", "tpq40", "tpq49", "tpq61", "tpq62", "tpq63")])$total$raw_alpha, 2)

#Neuroticism
m_neurot <- round(mean(df_dataset_val1$neurot), 1)
sd_neurot <- round(sd(df_dataset_val1$neurot), 1)
a_neurot <- round(psych::alpha(df_dataset_val1[, c("tpq2", "tpq3", "tpq12", "tpq13", "tpq14", "tpq25", "tpq26", "tpq27", "tpq41", "tpq42", "tpq43", "tpq50", "tpq51", "tpq52", "tpq64")])$total$raw_alpha, 2)

#Openness to Experience
m_open <- round(mean(df_dataset_val1$open), 1)
sd_open <- round(sd(df_dataset_val1$open), 1)
a_open <- round(psych::alpha(df_dataset_val1[, c("tpq4", "tpq5", "tpq15", "tpq16", "tpq17", "tpq28", "tpq29", "tpq44", "tpq45", "tpq53", "tpq54", "tpq65", "tpq66", "tpq67", "tpq68")])$total$raw_alpha, 2)

#Agreeableness
m_agree <- round(mean(df_dataset_val1$agree), 1)
sd_agree <- round(sd(df_dataset_val1$agree), 1)
a_agree <- round(psych::alpha(df_dataset_val1[, c("tpq6", "tpq7", "tpq18", "tpq30", "tpq31", "tpq32", "tpq33", "tpq46", "tpq55", "tpq56", "tpq57", "tpq69", "tpq70", "tpq71", "tpq72")], warnings = FALSE)$total$raw_alpha, 2)

#Conscientiousness
m_consc <- round(mean(df_dataset_val1$consc), 1)
sd_consc <- round(sd(df_dataset_val1$consc), 1)
a_consc <- round(psych::alpha(df_dataset_val1[, c("tpq8", "tpq19", "tpq20", "tpq21", "tpq34", "tpq35", "tpq36", "tpq47", "tpq48", "tpq58", "tpq59", "tpq60", "tpq73", "tpq74", "tpq75")], warnings = FALSE)$total$raw_alpha, 2)

#Summary Table - Form A
results_formA <- data.frame(Variable = c("TPQue5 - Extraversion", "TPQue5 - Neuroticism", "TPQue5 - Openness to Experience", "TPQue5 - Agreeableness", "TPQue5 - Conscientiousness"),
  Mean = c(m_extrv, m_neurot, m_open, m_agree, m_consc),
  SD = c(sd_extrv, sd_neurot, sd_open, sd_agree, sd_consc),
  Cronbachs_Alpha = c(a_extrv, a_neurot, a_open, a_agree, a_consc))

print("Form A (N = 153)")
print(results_formA)


# Form B (N = 151) - SWLS, PANAS, DASS-21, GPS, LOT-R

#SWLS
m_swls <- round(mean(df_dataset_val2$swls_tot), 1)
sd_swls <- round(sd(df_dataset_val2$swls_tot), 1)
a_swls <- round(psych::alpha(df_dataset_val2[, c("swls1", "swls2", "swls3", "swls4", "swls5")])$total$raw_alpha, 2)

#PANAS - Positive Affect
m_panas_po <- round(mean(df_dataset_val2$panas_po), 1)
sd_panas_po <- round(sd(df_dataset_val2$panas_po), 1)
a_panas_po <- round(psych::alpha(df_dataset_val2[, c("panas1", "panas3", "panas5", "panas9", "panas10", "panas12", "panas14", "panas16", "panas17", "panas19")])$total$raw_alpha, 2)

#PANAS - Negative Affect
m_panas_ne <- round(mean(df_dataset_val2$panas_ne), 1)
sd_panas_ne <- round(sd(df_dataset_val2$panas_ne), 1)
a_panas_ne <- round(psych::alpha(df_dataset_val2[, c("panas2", "panas4", "panas6", "panas7", "panas8", "panas11", "panas13", "panas15", "panas18", "panas20")])$total$raw_alpha, 2)

#DASS-21 - Stress
m_dass_strs <- round(mean(df_dataset_val2$dass_strs), 1)
sd_dass_strs <- round(sd(df_dataset_val2$dass_strs), 1)
a_dass_strs <- round(psych::alpha(df_dataset_val2[, c("dass1", "dass6", "dass8", "dass11", "dass12", "dass14", "dass18")])$total$raw_alpha, 2)

#DASS-21 - Anxiety
m_dass_anx <- round(mean(df_dataset_val2$dass_anx), 1)
sd_dass_anx <- round(sd(df_dataset_val2$dass_anx), 1)
a_dass_anx <- round(psych::alpha(df_dataset_val2[, c("dass2", "dass4", "dass7", "dass9", "dass15", "dass19", "dass20")])$total$raw_alpha, 2)

#DASS-21 - Depression
m_dass_dprs <- round(mean(df_dataset_val2$dass_dprs), 1)
sd_dass_dprs <- round(sd(df_dataset_val2$dass_dprs), 1)
a_dass_dprs <- round(psych::alpha(df_dataset_val2[, c("dass3", "dass5", "dass10", "dass13", "dass16", "dass17", "dass21")])$total$raw_alpha, 2)

#DASS-21 - Total
m_dass_tot <- round(mean(df_dataset_val2$dass_total), 1)
sd_dass_tot <- round(sd(df_dataset_val2$dass_total), 1)
a_dass_tot <- round(psych::alpha(df_dataset_val2[, c("dass1", "dass2", "dass3", "dass4", "dass5", "dass6", "dass7", "dass8", "dass9", "dass10", "dass11", "dass12", "dass13", "dass14", "dass15", "dass16", "dass17", "dass18", "dass19", "dass20", "dass21")])$total$raw_alpha, 2)

#GPS
m_gps <- round(mean(df_dataset_val2$Lay_total), 1)
sd_gps <- round(sd(df_dataset_val2$Lay_total), 1)
a_gps <- round(psych::alpha(df_dataset_val2[, c("lay1", "lay2", "lay3", "lay4", "lay5", "lay6", "lay7", "lay8", "lay9", "lay10", "lay11", "lay12", "lay13", "lay14", "lay15", "lay16", "lay17", "lay18", "lay19", "lay20")])$total$raw_alpha, 2)

#LOT-R
m_lotr <- round(mean(df_dataset_val2$LotR_tot), 1)
sd_lotr <- round(sd(df_dataset_val2$LotR_tot), 1)
a_lotr <- round(psych::alpha(df_dataset_val2[, c("lot_r1", "lot_r3", "lot_r4", "lot_r7", "lot_r9")])$total$raw_alpha, 2)

#Summary Table - Form B
results_formB <- data.frame(Variable = c("SWLS", "PANAS - Positive Affect", "PANAS - Negative Affect", "DASS-21 - Stress", "DASS-21 - Anxiety", "DASS-21 - Depression", "DASS-21 - Total", "GPS", "LOT-R"),
  Mean = c(m_swls, m_panas_po, m_panas_ne, m_dass_strs, m_dass_anx, m_dass_dprs, m_dass_tot, m_gps, m_lotr),
  SD = c(sd_swls, sd_panas_po, sd_panas_ne, sd_dass_strs, sd_dass_anx, sd_dass_dprs, sd_dass_tot, sd_gps, sd_lotr),
  Cronbachs_Alpha = c(a_swls, a_panas_po, a_panas_ne, a_dass_strs, a_dass_anx, a_dass_dprs, a_dass_tot, a_gps, a_lotr))

print("Form B (N = 151)")
print(results_formB)sych::alpha(df_dataset_val2[, c("lot_r1", "lot_r3", "lot_r4", "lot_r7", "lot_r9")])$total$raw_alpha, 2))
