Linear mixed model fit by REML. t-tests use Satterthwaite's
  method [lmerModLmerTest]
Formula: RATIO ~ ABUNDANCE1 + (1 | SEX)
   Data: df_1_rescaled

REML criterion at convergence: -66.2

Scaled residuals: 
    Min      1Q  Median      3Q     Max 
-1.6365 -0.3902 -0.0767  0.2151  5.5006 

Random effects:
 Groups   Name        Variance Std.Dev.
 SEX      (Intercept) 0.01639  0.128   
 Residual             0.01346  0.116   
Number of obs: 55, groups:  SEX, 3

Fixed effects:
            Estimate Std. Error       df t value Pr(>|t|)    
(Intercept)  0.69809    0.10305  5.98280   6.774 0.000512 ***
ABUNDANCE1  -0.01572    0.02911 52.08462  -0.540 0.591555    
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Correlation of Fixed Effects:
           (Intr)
ABUNDANCE1 -0.654
                  2.5 %     97.5 %
.sig01       0.04310342 0.32165722
.sigma       0.09592449 0.14108663
(Intercept)  0.49459679 0.90557526
ABUNDANCE1  -0.07180719 0.04397002
