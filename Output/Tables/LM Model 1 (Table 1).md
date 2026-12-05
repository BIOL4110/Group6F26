
Call:
lm(formula = HAWK_AVG_LAT ~ YEAR, data = AVG_LAT)

Residuals:
    Min      1Q  Median      3Q     Max 
-3.1892 -1.1012 -0.2392  1.1427  2.4540 

Coefficients:
             Estimate Std. Error t value Pr(>|t|)    
(Intercept) -949.9273   148.0632  -6.416 6.39e-06 ***
YEAR           0.4954     0.0737   6.722 3.58e-06 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 1.76 on 17 degrees of freedom
Multiple R-squared:  0.7266,	Adjusted R-squared:  0.7106 
F-statistic: 45.19 on 1 and 17 DF,  p-value: 3.578e-06

                  2.5 %       97.5 %
(Intercept) -1262.31325 -637.5413393
YEAR            0.33994    0.6509254
