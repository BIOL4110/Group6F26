Linear mixed model fit by REML. t-tests use Satterthwaite's
  method [lmerModLmerTest]
Formula: RATIO ~ ABUNDANCE2 + (1 | AGE) + (1 | SEX)
   Data: df_2_rescaled

REML criterion at convergence: -127.9

Scaled residuals: 
    Min      1Q  Median      3Q     Max 
-3.9462 -0.3119 -0.0886  0.2518  6.9260 

Random effects:
 Groups   Name        Variance  Std.Dev.
 AGE      (Intercept) 0.0001203 0.01097 
 SEX      (Intercept) 0.0164219 0.12815 
 Residual             0.0131344 0.11461 
Number of obs: 96, groups:  AGE, 6; SEX, 3

Fixed effects:
            Estimate Std. Error       df t value Pr(>|t|)   
(Intercept)  0.64318    0.08609  3.03081   7.471  0.00479 **
ABUNDANCE2   0.02342    0.03913 72.23185   0.598  0.55138   
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Correlation of Fixed Effects:
           (Intr)
ABUNDANCE2 -0.428
                  2.5 %     97.5 %
.sig01       0.00000000 0.05548346
.sig02       0.04721355 0.32049732
.sigma       0.09924794 0.13279447
(Intercept)  0.45526273 0.82617003
ABUNDANCE2  -0.05445012 0.09981965
