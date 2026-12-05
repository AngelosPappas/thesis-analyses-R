library(tidyverse)
library(psych)
library(here)

#Convergent and Discriminant Validity Analysis

#Load Datasets (semicolon-delimited CSV files)
df_formA <- read_csv2(here("data", "BTPS_validity_data1_scored.csv"), show_col_types = FALSE)
df_formB <- read_csv2(here("data", "BTPS_validity_data2_scored.csv"), show_col_types = FALSE)

#Calculate second-order BTPS total scores for Form A (N = 153)
df_formA <- df_formA %>%
  mutate(Rig = SOP + SWC, Selfcr = COM + DAA + SC + SPP, Narc = OOP + HC + ENT + GRAN)

#Calculate second-order BTPS total scores for Form B (N = 151)
df_formB <- df_formB %>%
  mutate(Rig = SOP + SWC, Selfcr = COM + DAA + SC + SPP, Narc = OOP + HC + ENT + GRAN)

#Select criterion variables for Form A and Form B
tpq5_vars  <- df_formA %>% select(extrv, neurot, open, agree, consc)
ext_crit_vars <- df_formB %>% select(swls_tot, panas_po, panas_ne, dass_strs, dass_anx, dass_dprs, dass_total, Lay_total, LotR_tot)

row_labels <- c("Extraversion", "Neuroticism", "Openness", "Agreeableness", "Conscientiousness", 
                "SWLS", "PANAS Positive", "PANAS Negative", "DASS Stress", "DASS Anxiety", "DASS Depression", "DASS Total", "GPS Procrastination", "LOT-R Optimism")

#Correlations of Second-Order Factors (Rig, Selfcr, Narc)

sec_ord_formA <- df_formA %>% select(Rig, Selfcr, Narc)
sec_ord_formB <- df_formB %>% select(Rig, Selfcr, Narc)

cor_sec_ord_A <- corr.test(tpq5_vars, sec_ord_formA, adjust = "none")
cor_sec_ord_B <- corr.test(ext_crit_vars, sec_ord_formB, adjust = "none")

#Combine Form A and Form B into unified tables (r and p-values)
sec_ord_r <- rbind(round(cor_sec_ord_A$r, 3), round(cor_sec_ord_B$r, 3))
sec_ord_p <- rbind(round(cor_sec_ord_A$p, 4), round(cor_sec_ord_B$p, 4))

rownames(sec_ord_r) <- row_labels
rownames(sec_ord_p) <- row_labels

print("Second-Order Factors - Pearson r:")
print(sec_ord_r)

print("Second-Order Factors - p-values:")
print(sec_ord_p)

#Correlations of First-Order Factors (SOP, SWC, COM, DAA, SC, SPP, OOP, HC, ENT, GRAN)

fir_ord_formA <- df_formA %>% select(SOP, SWC, COM, DAA, SC, SPP, OOP, HC, ENT, GRAN)
fir_ord_formB <- df_formB %>% select(SOP, SWC, COM, DAA, SC, SPP, OOP, HC, ENT, GRAN)

cor_fir_ord_A <- corr.test(tpq5_vars, fir_ord_formA, adjust = "none")
cor_fir_ord_B <- corr.test(ext_crit_vars, fir_ord_formB, adjust = "none")

#Combine Form A and Form B into unified tables (r and p-values)
fir_ord_r <- rbind(round(cor_fir_ord_A$r, 3), round(cor_fir_ord_B$r, 3))
fir_ord_p <- rbind(round(cor_fir_ord_A$p, 4), round(cor_fir_ord_B$p, 4))

rownames(fir_ord_r) <- row_labels
rownames(fir_ord_p) <- row_labels

print("First-Order Factors - Pearson r:")
print(fir_ord_r)

print("First-Order Factors - p-values:")
print(fir_ord_p)
