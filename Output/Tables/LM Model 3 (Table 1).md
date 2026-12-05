
Call:
lm(formula = HAWK_AVG_LAT ~ PREY_AVG_LAT, data = AVG_LAT)

Residuals:
    Min      1Q  Median      3Q     Max 
-5.1481 -1.9125  0.1385  2.0420  4.2729 

Coefficients:
             Estimate Std. Error t value Pr(>|t|)   
(Intercept)  -22.5833    20.3625  -1.109  0.28285   
PREY_AVG_LAT   1.6183     0.4845   3.340  0.00388 **
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 2.615 on 17 degrees of freedom
Multiple R-squared:  0.3962,	Adjusted R-squared:  0.3607 
F-statistic: 11.16 on 1 and 17 DF,  p-value: 0.00388

                   2.5 %    97.5 %
(Intercept)  -65.5443351 20.377706
PREY_AVG_LAT   0.5960418  2.640576
