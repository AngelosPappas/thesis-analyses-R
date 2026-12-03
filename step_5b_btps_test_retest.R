library(tidyverse)
library(here)

#Test-Retest Reliability Analysis (N = 79, 4-6 weeks interval)

#Load Dataset (semicolon-delimited CSV file)
df_test_retest <- read_csv2(here("data", "BTPS_test_retest_data.csv"), show_col_types = FALSE)

#Calculate total scores for Time 1 (btpsA_1-45) and Time 2 (btpsB_1-45)
df_test_retest <- df_test_retest %>%
  mutate(#First-order scores (Time 1)
    SOP_t1  = rowSums(select(., btps1:btps5)),
    SWC_t1  = rowSums(select(., btps6:btps10)),
    COM_t1  = rowSums(select(., btps11:btps15)),
    DAA_t1  = rowSums(select(., btps16:btps20)),
    SC_t1   = rowSums(select(., btps21:btps24)),
    SPP_t1  = rowSums(select(., btps25:btps28)),
    OOP_t1  = rowSums(select(., btps29:btps33)),
    HC_t1   = rowSums(select(., btps34:btps37)),
    ENT_t1  = rowSums(select(., btps38:btps41)),
    GRAN_t1 = rowSums(select(., btps42:btps45)),
    
    #Second-order scores (Time 1)
    Rig_t1 = rowSums(select(., btps1:btps10)),
    Selfcr_t1 = rowSums(select(., btps11:btps28)),
    Narc_t1 = rowSums(select(., btps29:btps45)),
    
    #First-order scores (Time 2)
    SOP_t2  = rowSums(select(., btpsb1:btpsb5)),
    SWC_t2  = rowSums(select(., btpsb6:btpsb10)),
    COM_t2  = rowSums(select(., btpsb11:btpsb15)),
    DAA_t2  = rowSums(select(., btpsb16:btpsb20)),
    SC_t2   = rowSums(select(., btpsb21:btpsb24)),
    SPP_t2  = rowSums(select(., btpsb25:btpsb28)),
    OOP_t2  = rowSums(select(., btpsb29:btpsb33)),
    HC_t2   = rowSums(select(., btpsb34:btpsb37)),
    ENT_t2  = rowSums(select(., btpsb38:btpsb41)),
    GRAN_t2 = rowSums(select(., btpsb42:btpsb45)),
    
    #Second-order scores (Time 2)
    Rig_t2 = rowSums(select(., btpsb1:btpsb10)),
    Selfcr_t2 = rowSums(select(., btpsb11:btpsb28)),
    Narc_t2 = rowSums(select(., btpsb29:btpsb45)))

#Second-Order Factors Test-Retest Correlations
cor_rig <- cor.test(df_test_retest$Rig_t1, df_test_retest$Rig_t2)
cor_selfcr  <- cor.test(df_test_retest$Selfcr_t1, df_test_retest$Selfcr_t2)
cor_narc  <- cor.test(df_test_retest$Narc_t1, df_test_retest$Narc_t2)

second_order_cor <- data.frame(Sec_Order_Factor = c("Rigid Perfectionism", "Self-Critical Perfectionism", "Narcissistic Perfectionism"), 
                               r = round(c(cor_rig$estimate, cor_selfcr$estimate, cor_narc$estimate), 2), p_value = c(cor_rig$p.value, cor_selfcr$p.value, cor_narc$p.value))

print("Test-Retest Reliability - Second-Order Factors:")
print(second_order_cor)

#First-Order Factors Test-Retest Correlations
cor_sop  <- cor.test(df_test_retest$SOP_t1, df_test_retest$SOP_t2)
cor_swc  <- cor.test(df_test_retest$SWC_t1, df_test_retest$SWC_t2)
cor_com  <- cor.test(df_test_retest$COM_t1, df_test_retest$COM_t2)
cor_daa  <- cor.test(df_test_retest$DAA_t1, df_test_retest$DAA_t2)
cor_sc   <- cor.test(df_test_retest$SC_t1, df_test_retest$SC_t2)
cor_spp  <- cor.test(df_test_retest$SPP_t1, df_test_retest$SPP_t2)
cor_oop  <- cor.test(df_test_retest$OOP_t1, df_test_retest$OOP_t2)
cor_hc   <- cor.test(df_test_retest$HC_t1, df_test_retest$HC_t2)
cor_ent  <- cor.test(df_test_retest$ENT_t1, df_test_retest$ENT_t2)
cor_gran <- cor.test(df_test_retest$GRAN_t1, df_test_retest$GRAN_t2)

first_order_cor <- data.frame(Fir_Ord_Factor = c("SOP", "SWC", "COM", "DAA", "SC", "SPP", "OOP", "HC", "ENT", "GRAN"), 
                              r = round(c(cor_sop$estimate, cor_swc$estimate, cor_com$estimate, cor_daa$estimate, cor_sc$estimate,cor_spp$estimate, cor_oop$estimate, cor_hc$estimate, cor_ent$estimate, cor_gran$estimate), 2), 
                              p_value = c(cor_sop$p.value, cor_swc$p.value, cor_com$p.value, cor_daa$p.value, cor_sc$p.value, cor_spp$p.value, cor_oop$p.value, cor_hc$p.value, cor_ent$p.value, cor_gran$p.value))

print("Test-Retest Reliability - First-Order Factors:")
print(first_order_cor)