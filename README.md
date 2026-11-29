# Formative-Assessment-12-Regression-Analysis

## Project Overview
This repository contains the R implementation and knitted statistical report for **BIO2105 Formative Assessment 12 (Chapter 9: Correlation and Simple Linear Regression Analysis)**. The project examines correlation properties, ordinary least squares (OLS) estimation, statistical inference, ANOVA sum-of-squares decomposition, and residual diagnostics using two built-in R datasets:

1. **`trees` (n = 31):** Investigates predicting timber `Volume` (cubic feet) from trunk `Girth` (inches) in black cherry trees (*Prunus serotina*), including linear transformation invariance under metric unit conversion (`cm` and `L`) and confidence vs. prediction intervals.
2. **`women` (n = 15):** Evaluates a simple linear regression predicting average `weight` (lbs) from `height` (inches) for American women aged 30–39, demonstrating ANOVA sum-of-squares decomposition and residual diagnostic checks for non-linearity.

## Repository Structure
```text
BIO2105-Regression-Analysis/
├── README.md                            # Project overview and reproduction steps
├── BIO2105_Regression_Analysis.R        # Commented, standalone executable R script
├── BIO2105_Regression_Analysis.Rmd      # Completed R Markdown source document
└── BIO2105_Regression_Analysis.html     # Knitted HTML report with plots and outputs
