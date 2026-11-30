library(tidyverse)
library(psych)
library(here)

#Internal Consistency Reliability with McDonald's Omega (N = 304)

##Load Dataset (semicolon-delimited CSV files)
df_dataset_all <- read_csv2(here("data", "BTPS_all_data.csv"), show_col_types = FALSE)

#First-Order Factors 
omega_F1_1 <- omega(select(df_dataset_all, btps1:btps5), nfactors = 1, plot = FALSE)$omega.tot    
omega_F1_2 <- omega(select(df_dataset_all, btps6:btps10), nfactors = 1, plot = FALSE)$omega.tot  
omega_F2_1 <- omega(select(df_dataset_all, btps11:btps15), nfactors = 1, plot = FALSE)$omega.tot  
omega_F2_2 <- omega(select(df_dataset_all, btps16:btps20), nfactors = 1, plot = FALSE)$omega.tot  
omega_F2_3 <- omega(select(df_dataset_all, btps21:btps24), nfactors = 1, plot = FALSE)$omega.tot  
omega_F2_4 <- omega(select(df_dataset_all, btps25:btps28), nfactors = 1, plot = FALSE)$omega.tot 
omega_F3_1 <- omega(select(df_dataset_all, btps29:btps33), nfactors = 1, plot = FALSE)$omega.tot  
omega_F3_2 <- omega(select(df_dataset_all, btps34:btps37), nfactors = 1, plot = FALSE)$omega.tot  
omega_F3_3 <- omega(select(df_dataset_all, btps38:btps41), nfactors = 1, plot = FALSE)$omega.tot  
omega_F3_4 <- omega(select(df_dataset_all, btps42:btps45), nfactors = 1, plot = FALSE)$omega.tot  

omega_first_order <- round(c(SOP = omega_F1_1, SWC = omega_F1_2, COM = omega_F2_1, DAA = omega_F2_2, SC = omega_F2_3, SPP = omega_F2_4, OOP = omega_F3_1, HC = omega_F3_2, ENT = omega_F3_3, GRAN = omega_F3_4), 2)

print("McDonald's Omega for First-Order Factors:")
print(omega_first_order)

#Second-Order Factors 
omega_rig <- omega(select(df_dataset_all, btps1:btps10), nfactors = 1, plot = FALSE)$omega.tot
omega_selfcr <- omega(select(df_dataset_all, btps11:btps28), nfactors = 1, plot = FALSE)$omega.tot
omega_narc <- omega(select(df_dataset_all, btps29:btps45), nfactors = 1, plot = FALSE)$omega.tot

omega_second_order <- round(c(Rigid_Perfectionism = omega_rig, Self_Critical_Perfectionism = omega_selfcr, Narcissistic_Perfectionism  = omega_narc), 2)

print("McDonald's Omega for Second-Order Factors:")
print(omega_second_order)