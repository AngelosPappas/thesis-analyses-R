library(tidyverse)
library(lavaan)
library(here)

#Load Dataset (semicolon-delimited CSV file)
df_dataset_all <- read_csv2(here("data", "BTPS_all_data.csv"), show_col_types = FALSE)

#Define CFA Model
btps_model <- '
  #First-order factors
  F1_1 =~ btps1 + btps2 + btps3 + btps4 + btps5      # SOP
  F1_2 =~ btps6 + btps7 + btps8 + btps9 + btps10     # SWC
  F2_1 =~ btps11 + btps12 + btps13 + btps14 + btps15 # COM
  F2_2 =~ btps16 + btps17 + btps18 + btps19 + btps20 # DAA
  F2_3 =~ btps21 + btps22 + btps23 + btps24          # SC
  F2_4 =~ btps25 + btps26 + btps27 + btps28          # SPP
  F3_1 =~ btps29 + btps30 + btps31 + btps32 + btps33 # OOP
  F3_2 =~ btps34 + btps35 + btps36 + btps37          # HC
  F3_3 =~ btps38 + btps39 + btps40 + btps41          # ENT
  F3_4 =~ btps42 + btps43 + btps44 + btps45          # GRAN

  #Second-order factors
  Sec_order_1 =~ F1_1 + F1_2                       # Rigid Perfectionism (use a*F1_1 + a*F1_2 in constrained model)
  Sec_order_2 =~ F2_1 + F2_2 + F2_3 + F2_4         # Self-Critical Perfectionism
  Sec_order_3 =~ F3_1 + F3_2 + F3_3 + F3_4         # Narcissistic Perfectionism
'

#Run CFA (WLSMV estimator for ordered categorical items)
fit_btps <- cfa(model = btps_model, data = df_dataset_all, ordered = paste0("btps", 1:45), estimator = "WLSMV")

#Chi-square and Fit Measures (CFI, TLI, RMSEA, SRMR)
print("Chi-Square and Fit Measures (Unconstrained Model):")
print(round(fitMeasures(fit_btps, c("chisq.scaled", "df.scaled", "pvalue.scaled", "cfi.scaled", "tli.scaled", "rmsea.scaled", "rmsea.ci.lower.scaled", "rmsea.ci.upper.scaled", "srmr", "srmr_bentler")), 3))

#Standardized Factor Loadings
print("Standardized Factor Loadings (Unconstrained Model):")
std_loadings <- standardizedSolution(fit_btps) %>%
  filter(op == "=~") %>%
  select(lhs, rhs, est.std, se, pvalue)
print(std_loadings)

#Residual Variances (#Note: F1_2  variance is -0.013 in lavaan 0.7-3 vs. -0.0177 in Jamovi 2.7.29 due to package version updates)
print("Variances (Unconstrained Model):")
variances <- parameterEstimates(fit_btps) %>%
  filter(op == "~~", lhs == rhs) %>%
  select(lhs, rhs, est, se, pvalue)
print(variances)