#Step 1: Install required packages **if missing** 
if(!requireNamespace("here", quietly = TRUE)) {source("R scripts/step_1_install_packages.R")}

library(here)
dir.create(here("outputs"), showWarnings = FALSE)

#Run all thesis analysis scripts and save results to the outputs folder

#Step 2: Sample Demographics
sink(here("outputs", "step_2_sample_descriptives.txt"))
source(here("R scripts", "step_2_sample_descriptives.R"), print.eval = TRUE)
sink()

#Step 3: Variables Descriptives & Cronbach's Alpha
sink(here("outputs", "step_3_variables_descriptives.txt"))
source(here("R scripts", "step_3_variables_descriptives.R"), print.eval = TRUE)
sink()

#Step 4: Unconstrained Second-Order Confirmatory Factor Analysis 
sink(here("outputs", "step_4a_btps_cfa_unconstrained.txt"))
source(here("R scripts", "step_4a_btps_cfa_unconstrained.R"), print.eval = TRUE)
sink()

#Step 4b: Constrained Second-Order Confirmatory Factor Analysis 
sink(here("outputs", "step_4b_btps_cfa_constrained.txt"))
source(here("R scripts", "step_4b_btps_cfa_constrained.R"), print.eval = TRUE)
sink()

#Step 5a: Internal Consistency (McDonald's Omega)
sink(here("outputs", "step_5a_btps_mcdonalds_omega.txt"))
source(here("R scripts", "step_5a_btps_mcdonalds_omega.R"), print.eval = TRUE)
sink()

#Step 5b: Test-Retest Reliability
sink(here("outputs", "step_5b_btps_test_retest.txt"))
source(here("R scripts", "step_5b_btps_test_retest.R"), print.eval = TRUE)
sink()

#Step 6: Convergent and Discriminant Validity
sink(here("outputs", "step_6_btps_validity.txt"))
source(here("R scripts", "step_6_btps_validity.R"), print.eval = TRUE)
sink()
