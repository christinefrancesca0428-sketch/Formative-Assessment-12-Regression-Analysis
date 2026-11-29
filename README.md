# Formative Assessment 12: Regression Analysis

## Research Objectives

This project applies correlation and simple linear regression methods in R to two built-in datasets (`trees` and `women`) to:

1. **Assess Correlation & Transformation Invariance (`trees`, n = 31):** Measure the linear relationship between trunk `Girth` ($x$) and timber `Volume` (y) using Pearson's r, and verify its invariance under positive metric unit conversions (`cm` and `L`).
2. **Estimate OLS Models & Statistical Inference (`trees`, n = 31):** Fit an Ordinary Least Squares (OLS) regression line, verify its mathematical properties, test slope significance, and compare confidence vs. prediction intervals.
3. **Evaluate ANOVA Decomposition & Model Assumptions (`women`, n = 15):** Decompose total variance for `weight` predicted by `height`, and inspect residual diagnostic plots (**Residuals vs. Fitted** and **Normal Q–Q**) to detect non-linearity.

## Repository Guide

```text
BIO2105-Regression-Analysis/
├── README.md                            # Project overview, objectives, repository guide, and reproduction steps
├── BIO2105_Regression_Analysis.R        # Commented, standalone executable R script covering Tasks 1–10
├── BIO2105_Regression_Analysis.Rmd      # Completed R Markdown source file with code chunks and interpretations
└── BIO2105_Regression_Analysis.html     # Knitted HTML report containing all rendered outputs, tables, and plots
```

* **`README.md`**: Documentation summarizing the study goals, file organization, and step-by-step execution instructions.
* **`BIO2105_Regression_Analysis.R`**: Clean, self-contained R script containing all statistical computations, manual formula verifications, and base R graphics.
* **`BIO2105_Regression_Analysis.Rmd`**: Reproducible R Markdown document combining narrative explanations, LaTeX equations, code chunks, and statistical interpretations.
* **`BIO2105_Regression_Analysis.html`**: Final rendered report generated from the `.Rmd` source file.

## Instructions to Reproduce the Analysis

### Prerequisites

* **R** (version $\ge 4.0.0$)
* **RStudio** (recommended for knitting the R Markdown report)
* **R Packages:** `rmarkdown` and `knitr` (only required to knit `.Rmd` to `.html`; all statistical functions and datasets—`trees` and `women`—are included in base R).

### Step 1: Clone or Download the Repository

Open your terminal (or Git Bash) and clone the repository to your local machine:

```bash
git clone https://github.com/<your-username>/BIO2105-Regression-Analysis.git
cd BIO2105-Regression-Analysis
```

*(Alternatively, click **Code > Download ZIP** on GitHub and extract the folder.)*

### Step 2: Run the Standalone R Script (`BIO2105_Regression_Analysis.R`)

1. Launch **RStudio** and set your working directory to the repository folder (`Session > Set Working Directory > To Source File Location`).
2. Open `BIO2105_Regression_Analysis.R`.
3. Select all code and execute it (`Ctrl + Alt + R` on Windows/Linux or `Cmd + Option + R` on macOS) to print all correlation metrics, regression summaries, ANOVA tables, confidence/prediction intervals, and diagnostic plots.

### Step 3: Knit the R Markdown Report (`BIO2105_Regression_Analysis.Rmd`)

1. Open `BIO2105_Regression_Analysis.Rmd` in **RStudio**.
2. Click the **Knit** button at the top of the editor pane (or run the following command in the R Console):

   ```r
   rmarkdown::render("BIO2105_Regression_Analysis.Rmd", output_format = "html_document")
   ```

3. RStudio will execute all 10 task chunks and output an updated `BIO2105_Regression_Analysis.html` file in the same directory.
