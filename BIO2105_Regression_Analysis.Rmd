---
title: "BIO2105: Chapter 9 — Regression Analysis"
subtitle: "Correlation, Simple Linear Regression, and Residual Diagnostics (30 Points)"
author: "Student Name: Condolon, Christine Francesca A., Llaneza, Stassja Jedwig, & Khan, Ahmad Jonathan  | Section: 4"
date: "`r Sys.Date()`"
output:
  html_document:
    toc: true
    toc_float: true
    theme: flatly
    highlight: tango
  pdf_document:
    toc: true
---

```{r setup, include=FALSE}
knitr::opts_chunk$set(
  echo = TRUE,
  warning = FALSE,
  message = FALSE,
  fig.width = 7,
  fig.height = 5
)
```

# Part I: Black Cherry Trees Dataset (`trees`) — 18 Points

The built-in `trees` dataset contains measurements of diameter (`Girth`, in inches at 4 ft 6 in above ground), `Height` (in feet), and timber `Volume` (in cubic feet) for $n = 31$ felled black cherry trees. Here, we investigate whether tree girth ($x$) can predict timber volume ($y$).

### Task 1: Variable Roles & Data Exploration (2 Points)

- **Goal:** Inspect the dataset structure and define the predictor ($x$) and response ($y$) variables.

```{r part1-task1}
# Load built-in dataset
data(trees)

# Inspect first few rows, structure, and summary statistics
head(trees)
str(trees)
summary(trees[, c("Girth", "Volume")])
```

> **Interpretation (Task 1):**
>
> - Predictor (x): Girth (tree trunk diameter), measured in inches ($\text{in}$) (conventionally measured at 4 ft 6 in above ground in the trees dataset; Height, measured in feet ($\text{ft}$), can also be examined as a secondary predictor in multiple regression). 
> - Response (y): Volume (timber volume), measured in cubic feet ($\text{ft}^3$), as a tree's wood volume depends on its trunk girth/height rather than determining its girth.
> - Exchangeable in Correlation ($r(x,y) = r(y,x)$): Pearson's correlation coefficient measures the strength and direction of a symmetric linear association between two standardized variables. Because the covariance $\text{Cov}(x, y) = \text{Cov}(y, x)$ and the product of standard deviations $s_x s_y = s_y s_x$ are invariant to swapping the two variables, $r(x, y)$ stays identical whether you put Girth or Volume first.
> - Not Symmetric in Regression: Ordinary least squares (OLS) regression is directional because it predicts the conditional mean of y given x, $\mathbb{E}[Y \mid X = x]$, by minimizing the vertical squared residuals ($\sum (y_i - \hat{y}_i)^2$). Swapping x and y changes which variable has measurement/prediction error minimized vertically and alters the slope: $$\hat{\beta}_{y\vert{}x} = r \frac{s_y}{s_x} \neq \frac{1}{\hat{\beta}_{x\vert{}y}} (unless \vert{}r\vert{} = 1)$$ Thus, regressing Volume on Girth yields a different line and prediction model than regressing Girth on Volume.

------------------------------------------------------------------------

### Task 2: Scatter Plot with Fitted Regression Line (3 Points)

- **Goal:** Visualize the linear relationship between `Girth` ($x$) and `Volume` ($y$) and overlay the Ordinary Least Squares (OLS) regression line.

```{r part1-task2}
# Fit simple linear regression model
tree_model <- lm(Volume ~ Girth, data = trees)

# Create scatter plot with OLS regression line
plot(trees$Girth, trees$Volume,
     xlab = "Tree Girth (inches)",
     ylab = "Timber Volume (cubic feet)",
     main = "Black Cherry Trees: Girth vs. Timber Volume (n = 31)",
     pch = 19, col = "steelblue", cex = 1.2)

grid(col = "gray80")
abline(tree_model, col = "darkorange", lwd = 2)

legend("topleft",
       legend = c("Observed Trees", "OLS Regression Line"),
       pch = c(19, NA),
       lty = c(NA, 1),
       col = c("steelblue", "darkorange"),
       lwd = c(NA, 2))
```

> **Interpretation (Task 2):**
>
> - Based on the scatter plot for the $n = 31$ black cherry trees, the relationship between Tree Girth (in inches) and Timber Volume (in cubic feet) can be described as follows:
> - Direction: Positive—as tree girth increases from roughly $8\text{ in}$ to over $20\text{ in}$, timber volume consistently increases from around $10\text{ ft}^3$ to nearly $80\text{ ft}^3$.
> - Form: Predominantly linear with slight upward curvature—most points cluster tightly around the orange ordinary least squares (OLS) regression line, though a slight gentle curve or spread appears at larger girths (e.g., around $16\text{–}21\text{ in}$), which is physically intuitive since cross-sectional area scales with the square of diameter/girth.
> -  Apparent Strength: Strong, the data points lie relatively close to the fitted regression line across the entire range of girths, with only moderate vertical scatter around the trend and one notable high-leverage point near girth $\approx 20.6\text{ in}$ and volume $\approx 77\text{ ft}^3$.

------------------------------------------------------------------------

### Task 3: Pearson's Correlation Coefficient ($r$) — Built-in vs. Manual Formula (3 Points)

- **Goal:** Compute Pearson's $r$ using `cor()`, verify it manually using the standardized average product formula, and test for statistical significance using `cor.test()`.

$$r = \frac{1}{n-1}\sum_{i=1}^{n}\left(\frac{x_i - \bar{x}}{s_x}\right)\left(\frac{y_i - \bar{y}}{s_y}\right)$$

```{r part1-task3}
# Built-in Pearson correlation
r_builtin <- cor(trees$Girth, trees$Volume)
print(paste("Built-in correlation r =", round(r_builtin, 6)))

# Manual calculation using standardized units
n <- nrow(trees)
x_bar <- mean(trees$Girth)
y_bar <- mean(trees$Volume)
s_x <- sd(trees$Girth)
s_y <- sd(trees$Volume)

r_manual <- (1 / (n - 1)) * sum(((trees$Girth - x_bar) / s_x) * ((trees$Volume - y_bar) / s_y))
print(paste("Manual correlation r   =", round(r_manual, 6)))

# Significance test for correlation
cor.test(trees$Girth, trees$Volume)
```

> **Interpretation (Task 3):**
>
> - r_builtin (0.967119) and r_manual (0.967119) match identically (with cor.test() reporting 0.9671194).
> - t-statistic: t = 20.478
> - Degrees of freedom: $\text{df} = 29$
> - p-value: p < 2.2 $\times 10^{-16}$ (< 2.2e-16)

------------------------------------------------------------------------

### Task 4: Invariance Under Linear Transformation (2 Points)

- **Goal:** Verify the theorem $r(cx + d, ay + b) = r(x, y)$ for $c > 0, a > 0$ by converting `Girth` from inches to centimeters ($1\text{ in} = 2.54\text{ cm}$) and `Volume` from cubic feet to liters ($1\text{ ft}^3 = 28.3168\text{ L}$).

```{r part1-task4}
# Convert units (linear scaling with positive constants)
girth_cm <- 2.54 * trees$Girth
volume_L <- 28.3168 * trees$Volume

# Compare correlation before and after unit conversion
r_metric <- cor(girth_cm, volume_L)

print(paste("Original r (in, ft^3):", round(r_builtin, 6)))
print(paste("Metric r   (cm, L)   :", round(r_metric, 6)))
print(paste("Absolute difference  :", abs(r_builtin - r_metric)))
```

> **Interpretation (Task 4):**
>
> - Pearson's correlation coefficient r is dimensionless (scale-invariant) because it is computed from standardized z-scores ($z_x = \frac{x_i - \bar{x}}{s_x}$ and $z_y = \frac{y_i - \bar{y}}{s_y}$). Converting units from ($\text{in}$, $\text{ft}^3$) to ($\text{cm}$, $\text{L}$) applies positive linear scaling transformations ($x^* = a x$ with $a = 2.54 > 0$, and $y^* = c y$ with $c \approx 28.3168 > 0$), which multiply both the numerator and denominator of the z-scores by the exact same positive constants. Because those scaling factors cancel out completely, every z-score—and therefore r (0.967119, with an absolute difference of 0) remains unchanged. Moreover, the regression slope $b_1$ is not invariant under unit conversion because it carries physical units ($\frac{\text{units of } y}{\text{units of } x}$). Under positive linear scaling $x^* = a x$ and $y^* = c y$, the slope rescales proportionally to the ratio of the conversion factors: $$b_1^* = r \frac{s_{y^*}}{s_{x^*}} = r \frac{c s_y}{a s_x} = \left(\frac{c}{a}\right) b_1$$  
Specifically, converting from $\text{ft}^3/\text{in}$ to $\text{L}/\text{cm}$ multiplies $b_1$ by $\frac{28.3168}{2.54}$ $\approx 11.1484$.

------------------------------------------------------------------------

### Task 5: Simple Linear Regression Estimation & Centroid Property (3 Points)

- **Goal:** Extract the OLS estimates $b_0$ and $b_1$, verify $b_1 = r \cdot (s_y / s_x)$, and confirm that the regression line passes through the centroid $(\bar{x}, \bar{y})$.

```{r part1-task5}
# Extract model coefficients
coeffs <- coef(tree_model)
b0 <- coeffs[1]
b1 <- coeffs[2]
print(coeffs)

# Verify slope relationship with r: b1 = r * (s_y / s_x)
b1_from_r <- r_builtin * (s_y / s_x)
print(paste("Slope from lm()        :", round(b1, 6)))
print(paste("Slope from r*(s_y/s_x) :", round(b1_from_r, 6)))

# Verify regression line passes through (x_bar, y_bar)
y_hat_at_xbar <- b0 + b1 * x_bar
print(paste("Sample mean y_bar      :", round(y_bar, 6)))
print(paste("Predicted y at x_bar   :", round(y_hat_at_xbar, 6)))
```

> **Interpretation (Task 5):**
>
> - $$\widehat{\text{Volume}} = -36.9435 + 5.0659(\text{Girth})$$
> - For every 1-inch increase in a black cherry tree's trunk girth, its expected (mean) timber volume increases by approximately $5.07\text{ cubic feet}$ ($5.0659\text{ ft}^3$). Additionally, the intercept does not have a physically meaningful interpretation. It mathematically predicts a timber volume of $-36.94\text{ cubic feet}$ when a tree's girth is $0\text{ inches}$, which is physically impossible (volume cannot be negative, and a tree with $0\text{ in}$ girth does not exist). Furthermore, $x = 0\text{ in}$ lies far outside the observed data range of roughly $8.3\text{ in}$ to $20.6\text{ in}$, making it an invalid extrapolation.

------------------------------------------------------------------------

### Task 6: Coefficient of Determination ($R^2$) (2 Points)

- **Goal:** Compute $R^2$ from the model summary and verify that $R^2 = r^2$ in simple linear regression.

```{r part1-task6}
r_squared <- summary(tree_model)$r.squared
print(paste("R-squared from summary():", round(r_squared, 6)))
print(paste("r^2 from correlation   :", round(r_builtin^2, 6)))
```

> **Interpretation (Task 6):**
>
> - Value of $R^2$: 93.53\% (from $R^2$ = 0.93532).
> - Approximately 93.53\% of the total variation in timber volume is explained by its linear relationship with tree girth. The remaining 6.47\% of the variation in timber volume is due to other factors not included in the model (such as tree height, wood density, or random sampling variation).

------------------------------------------------------------------------

### Task 7: Inference for Slope & Confidence vs. Prediction Intervals (3 Points)

- **Goal:** Test $H_0: \beta_1 = 0$, compute the 95% confidence interval for $\beta_1$, and compare 95% confidence intervals (for mean response) against 95% prediction intervals (for individual trees) at `Girth = c(10, 14, 18)` inches.

```{r part1-task7}
# Full regression summary and 95% CI for parameters
summary(tree_model)
confint(tree_model, level = 0.95)

# New girth values for prediction
new_trees <- data.frame(Girth = c(10, 14, 18))

# 95% Confidence Interval for MEAN volume
ci_mean <- predict(tree_model, newdata = new_trees, interval = "confidence", level = 0.95)
print("95% Confidence Intervals (Mean Response):")
print(round(ci_mean, 3))

# 95% Prediction Interval for INDIVIDUAL tree volume
pi_indiv <- predict(tree_model, newdata = new_trees, interval = "prediction", level = 0.95)
print("95% Prediction Intervals (Individual Response):")
print(round(pi_indiv, 3))
```

> **Interpretation (Task 7):**
>
> - t-statistic: 20.48
> - p-value: < $2 \times 10^{-16}$
> - 95% Confidence Interval: [4.560, 5.572] (specifically [4.559914, 5.571799])
> - $Conclusion$: Since p < $2 \times 10^{-16}$ < $\alpha = 0.05$ (and the 95% confidence interval does not contain 0), we reject H_0. There is statistically significant evidence of a positive linear relationship between tree girth and timber volume ($b_1$ = 5.0659, t(29) = 20.48, p < 0.001).
>
> ***Comparison of Interval Widths at Girth = 14 inches:***
>
> - 95% Confidence Interval (Mean Response): [32.371, 35.586]
> - Width: 35.586 - 32.371 = $\mathbf{3.215\text{ cubic feet}}$
> - 95% Prediction Interval (Individual Response): [25.135, 42.822]
> - Width: 42.822 - 25.135 = $\mathbf{17.687\text{ cubic feet}}$
> - Comparison: The 95% prediction interval is 14.472$\text{ cubic feet}$ wider (roughly 5.5 times wider) than the 95% confidence interval.
>
> ***Mathematical Explanation:***
>
> - A confidence interval estimates the conditional mean response $E(Y \mid X = x_0)$, so its margin of error only accounts for the uncertainty in estimating the regression line itself (via $\hat{\beta}_0$ and $\hat{\beta}_1$): $$\text{SE}_{\text{CI}} = s_e \sqrt{\frac{1}{n} + \frac{(x_0 - \bar{x})^2}{\sum (x_i - \bar{x})^2}}$$ A prediction interval predicts a single future observation $Y_{\text{new}} = \beta_0 + \beta_1 x_0 + \varepsilon$, which adds the irreducible variance of an individual random error term ($\sigma^2$, estimated by $s_e^2$) on top of the estimation uncertainty of the mean line: $$\text{SE}_{\text{PI}} = s_e \sqrt{1 + \frac{1}{n} + \frac{(x_0 - \bar{x})^2}{\sum (x_i - \bar{x})^2}}$$ Because of the additional +1 inside the square root ($\text{Var}(Y_{\text{new}}$ - $\hat{y}_0)$ = $\sigma^2$ + $\text{Var}(\hat{y}_0)$), $\text{SE}_{\text{PI}}$ is always strictly larger than $\text{SE}_{\text{CI}}$, making the prediction interval wider.

------------------------------------------------------------------------

# Part II: American Women Height & Weight Dataset (`women`) — 12 Points

The built-in `women` dataset provides average weights (`weight`, in lbs) for American women aged 30–39 across $n = 15$ discrete heights (`height`, in inches, from 58 to 72 inches). We fit a simple linear regression predicting `weight` ($y$) from `height` ($x$) and evaluate model assumptions.

### Task 8: Model Fitting & Scatter Plot (3 Points)

- **Goal:** Fit `lm(weight ~ height, data = women)`, inspect the model summary, and plot the data with the fitted line.

```{r part2-task8}
data(women)
head(women)

women_model <- lm(weight ~ height, data = women)
summary(women_model)

plot(women$height, women$weight,
     xlab = "Height (inches)",
     ylab = "Weight (lbs)",
     main = "American Women (Ages 30-39): Height vs. Weight (n = 15)",
     pch = 19, col = "steelblue", cex = 1.2)
grid(col = "gray80")
abline(women_model, col = "darkorange", lwd = 2)
legend("topleft",
       legend = c("Observed Data", "OLS Regression Line"),
       pch = c(19, NA), lty = c(NA, 1),
       col = c("steelblue", "darkorange"), lwd = c(NA, 2))
```

> **Interpretation (Task 8):**
>
> -  Fitted Regression Equation: $\widehat{\text{Weight}} = -87.5167 + 3.4500(\text{Height})$
> - Coefficient of Determination (R^2): 0.991 (or 99.1\%)
> - p-value for the Slope: $1.09 \times 10^{-14}$
> - Evaluation of the Linear Fit:
Based solely on $R^2$ and the scatter plot, the linear fit appears very strong, $R^2$ = 0.991 indicates that 99.1\% of the variation in weight is explained by the linear regression on height, and all observed data points lie tightly clustered along the orange OLS regression line with a clear upward trend. 

------------------------------------------------------------------------

### Task 9: ANOVA Table & Sum of Squares Decomposition (4 Points)

- **Goal:** Generate the ANOVA table via `anova()` and manually verify the sum-of-squares identity:

$$SS_{\text{Total}} = SS_{\text{Regression}} + SS_{\text{Error}}$$

```{r part2-task9}
# Built-in ANOVA table
anova(women_model)

# Manual sum of squares calculation using fitted() and residuals()
y_obs  <- women$weight
y_hat  <- fitted(women_model)
res    <- residuals(women_model)
y_mean <- mean(y_obs)

ss_total <- sum((y_obs - y_mean)^2)
ss_reg   <- sum((y_hat - y_mean)^2)
ss_error <- sum(res^2)

print(paste("SS_Total             :", round(ss_total, 4)))
print(paste("SS_Reg               :", round(ss_reg, 4)))
print(paste("SS_Error             :", round(ss_error, 4)))
print(paste("SS_Reg + SS_Error    :", round(ss_reg + ss_error, 4)))
print(paste("R^2 = SS_Reg/SS_Total:", round(ss_reg / ss_total, 6)))
```

> **Interpretation (Task 9):**
>
> - $SS_{\text{Reg}}$: 3332.7
> - $SS_{\text{Error}}$: 30.2333 (displayed as 30.2 in the ANOVA table)
> - $SS_{\text{Total}}$: 3362.9333 (confirming $SS_{\text{Reg}} + SS_{\text{Error}}$ = 3332.7 + 30.2333 = 3362.9333)
> - F-statistic: 1433 (on 1 and 13 degrees of freedom, p = 1.091 $\times 10^{-14}$)
> - From the Task 8 regression summary, the t-statistic for the slope (height) is t = 37.85 (or more precisely, $\frac{3.45000}{0.09114} \approx 37.85385$): $$t^2 = (37.85)^2 = 1432.6225 \approx 1433$$ Using unrounded values (t $\approx 37.85385$), $t^2$ = 1432.91 $\approx 1433$, matching the ANOVA F-value of 1433 up to display rounding.

------------------------------------------------------------------------

### Task 10: Residual Diagnostics & Assumption Checking (5 Points)

- **Goal:** Inspect the **Residuals vs. Fitted** plot and the **Normal Q–Q** plot to check linearity, constant variance (homoscedasticity), and normality of residuals.

```{r part2-task10, fig.height=6}
# 2x2 standard R diagnostic panel
par(mfrow = c(2, 2))
plot(women_model)
par(mfrow = c(1, 1))

# Dedicated Residuals vs. Fitted plot with zero reference line
plot(fitted(women_model), residuals(women_model),
     xlab = "Fitted Values (lbs)",
     ylab = "Residuals (lbs)",
     main = "Residuals vs. Fitted Values (women_model)",
     pch = 19, col = "steelblue", cex = 1.2)
grid(col = "gray80")
abline(h = 0, col = "red", lty = 2, lwd = 2)
```

> **Interpretation (Task 10):**
>
> - **Linearity & Constant Variance:** In the Residuals vs Fitted plot, the residuals do not scatter randomly around the horizontal 0 line; instead, they follow a pronounced, smooth U-shaped (parabolic) curve, with positive residuals at the low and high fitted values and negative residuals in the middle range. In the Scale-Location plot, the spread of standardized residuals fluctuates along the curve rather than forming a flat, uniform horizontal band, which is largely an artifact of the unmodeled curvature rather than pure heteroscedasticity. Moreover, $R^2$ measures the overall proportion of total variance captured by the linear trend across a wide range of X. Because weight increases strongly and monotonically with height, a straight line captures over 99\% of the gross upward movement. However, the true underlying relationship between height and weight is slightly nonlinear (accelerating upward), a straight line systematically underpredicts weight at the shortest and tallest heights (yielding positive residuals) and overpredicts weight at intermediate heights (yielding negative residuals), violating the linearity $(E[\varepsilon \mid X] = 0)$ and independence of errors assumptions.
> - **Normality:** In the Q-Q Residuals plot, the central observations (roughly between theoretical quantiles -1 and +0.7) hug the diagonal reference line reasonably closely, but both tails curve upward above the line—most noticeably at the upper-right tail and slightly at the lower-left tail.  This upward bowing reflects the right-skewed distribution of residuals caused by the unmodeled parabolic curvature rather than true normal error noise.
> - **Conclusion:** A high $R^2$ only indicates strong global correlation/explained variance; it is completely blind to systematic patterns in the residuals. Even when $R^2$ = 0.991, fitting a strictly linear model to curved data produces biased predictions across specific ranges of X and invalidates standard error, confidence interval, and hypothesis test assumptions.Because the residuals exhibit a clean, symmetric U-shaped curve, a quadratic (second-degree polynomial) regression model adding a squared height term $\widehat{\text{weight}} = b_0 + b_1(\text{height}) + b_2(\text{height}^2)$—(or a power/allometric relationship, since body mass naturally scales closer to $\text{height}^2$ or $\text{height}^3$) would capture the upward curvature and eliminate the systematic residual pattern.
