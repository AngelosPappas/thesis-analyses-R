# thesis-analyses-R

## Psychometric Adaptation and Evaluation of the BTPS in the Greek Population

### Overview
This repository contains the R scripts, datasets, and statistical outputs conducted as part of my undergraduate thesis on the psychometric adaptation and evaluation of the **Big Three Perfectionism Scale (BTPS)** in the Greek population (N = 304).

The project focuses on the linguistic and conceptual adaptation of the instrument, the examination of its hierarchical factor structure through second-order Confirmatory Factor Analysis (CFA), and the assessment of its psychometric properties (internal consistency, test-retest reliability, and convergent/discriminant validity), based on Smith et al. (2016).

### Key Results Summary
- **Second-Order CFA (Constrained WLSMV, N = 304):** χ²(933) = 2157, p < .001, χ²/df = 2.31, CFI = .944, TLI = .941, RMSEA = .066 (95% CI [.062, .069]), SRMR = .081
- **Composite Reliability (McDonald's ω):** .82 - .93 across the 10 first-order facets; .92 - .94 across the 3 second-order factors (Rigid, Self-Critical, and Narcissistic Perfectionism)
- **Test-Retest Stability (n = 79, 4 – 6 weeks):** r = .78 - .84 (p < .001) across the three higher-order dimensions

### Purpose
The aim of this repository is to provide a transparent, well-documented, and reproducible R workflow for all statistical analyses reported in the thesis.

### Data Anonymization and Ethics
All datasets in `data/` are fully anonymized and contain no personally identifiable information or raw participant linkage codes. Data collection adhered to institutional ethical guidelines, and all participants provided informed consent prior to participation.

### Repository Structure
- `data/`: Contains the semicolon-delimited CSV datasets used across the analyses:
  - `BTPS_all_data.csv`: Full sample dataset (N = 304) for second-order CFA and internal consistency analyses.
  - `BTPS_validity_data1_scored.csv`: Validation subsample Form A (N = 153) containing BTPS and TPQue5 scores.
  - `BTPS_validity_data2_scored.csv`: Validation subsample Form B (N = 151) containing BTPS and external criterion scales (SWLS, PANAS, DASS-21, GPS, LOT-R).
  - `BTPS_test_retest_data.csv`: Longitudinal subsample (N = 79, 4 – 6 weeks interval) for test-retest reliability.
- `R scripts/`: Contains the modular R scripts for each analytical step:
  - `step_1_install_packages.R`: Installs all required R packages for the project.
  - `step_2_sample_descriptives.R`: Sample demographic characteristics (age, gender, occupation).
  - `step_3_variables_descriptives.R`: Descriptive statistics (Means, SDs) and Cronbach's alpha for the study variables (Form A and Form B).
  - `step_4a_btps_cfa_unconstrained.R`: Unconstrained second-order CFA of the BTPS using WLSMV estimation (identifying the Heywood case on SWC).
  - `step_4b_btps_cfa_constrained.R`: Final constrained second-order CFA applying an equality constraint (`a*F1_1 + a*F1_2`) on Rigid Perfectionism loadings to achieve local identification.
  - `step_5a_btps_mcdonalds_omega.R`: Internal consistency reliability using McDonald's omega for the 10 first-order and 3 second-order factors (N = 304).
  - `step_5b_btps_test_retest.R`: Test-retest reliability (Pearson's r) across a 4–6 week interval (N = 79).
  - `step_6_btps_validity.R`: Convergent and discriminant validity analyses (Pearson correlations between BTPS first- and second-order factors and external criteria).
- `outputs/`: Contains the formatted `.txt` output files generated automatically by the master script for steps 2 through 6.
- `run_all_analyses.R`: Master script that executes all analysis scripts sequentially and saves their outputs to the `outputs/` directory.
- `thesis-analyses-R.Rproj`: RStudio project file defining the root directory for reproducible relative paths via `here()`.
 
### How to Reproduce the Analyses
1. Clone or download this repository and open the project directory in RStudio.
2. Run `R scripts/step_1_install_packages.R` to ensure all required packages are installed.
3. Run `run_all_analyses.R` to execute all statistical analyses and reproduce the output files in `outputs/`.

### Packages Used
- `tidyverse`
- `lavaan`
- `psych`
- `here`

### References
Smith, M. M., Saklofske, D. H., Stoeber, J., & Sherry, S. B. (2016). The Big Three Perfectionism Scale: A new measure of perfectionism. *Journal of Psychoeducational Assessment*, 34(7), 670–687. https://doi.org/10.1177/0734282916651539
