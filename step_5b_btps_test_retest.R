library(tidyverse)
library(here)

#Test-Retest Reliability Analysis (N = 79, 4-6 weeks interval)

##Load Dataset (semicolon-delimited CSV file)
df_test_retest <- read_csv2(here("data", "BTPS_test_retest_data.csv"), show_col_types = FALSE)

###Calculate total scores for Time 1 (btpsA_1-45) and Time 2 (btpsB_1-45)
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
res_rig <- cor.test(df_test_retest$Rig_t1, df_test_retest$Rig_t2)
res_selfcr  <- cor.test(df_test_retest$Selfcr_t1, df_test_retest$Selfcr_t2)
res_narc  <- cor.test(df_test_retest$Narc_t1, df_test_retest$Narc_t2)

table_retest <- data.frame(Factor = c("Rigid Perfectionism", "Self-Critical Perfectionism", "Narcissistic Perfectionism"), r = round(c(res_rig$estimate, res_selfcr$estimate, res_narc$estimate), 2), p_value = c(res_rig$p.value, res_selfcr$p.value, res_narc$p.value))

print("Test-Retest Reliability - Second-Order Factors:")
print(table_retest)

####First-Order Facets Test-Retest Correlations
res_sop  <- cor.test(df_test_retest$SOP_t1, df_test_retest$SOP_t2)
res_swc  <- cor.test(df_test_retest$SWC_t1, df_test_retest$SWC_t2)
res_com  <- cor.test(df_test_retest$COM_t1, df_test_retest$COM_t2)
res_daa  <- cor.test(df_test_retest$DAA_t1, df_test_retest$DAA_t2)
res_sc   <- cor.test(df_test_retest$SC_t1, df_test_retest$SC_t2)
res_spp  <- cor.test(df_test_retest$SPP_t1, df_test_retest$SPP_t2)
res_oop  <- cor.test(df_test_retest$OOP_t1, df_test_retest$OOP_t2)
res_hc   <- cor.test(df_test_retest$HC_t1, df_test_retest$HC_t2)
res_ent  <- cor.test(df_test_retest$ENT_t1, df_test_retest$ENT_t2)
res_gran <- cor.test(df_test_retest$GRAN_t1, df_test_retest$GRAN_t2)

first_order_retest <- data.frame(Facet = c("SOP", "SWC", "COM", "DAA", "SC", "SPP", "OOP", "HC", "ENT", "GRAN"), r = round(c(res_sop$estimate, res_swc$estimate, res_com$estimate, res_daa$estimate, res_sc$estimate,res_spp$estimate, res_oop$estimate, res_hc$estimate, res_ent$estimate, res_gran$estimate), 2),
  p_value = c(res_sop$p.value, res_swc$p.value, res_com$p.value, res_daa$p.value, res_sc$p.value, res_spp$p.value, res_oop$p.value, res_hc$p.value, res_ent$p.value, res_gran$p.value))

print("Test-Retest Reliability - First-Order Factors:")
print(first_order_retest)
