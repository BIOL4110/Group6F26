
Call:
lm(formula = PREY_AVG_LAT ~ YEAR, data = AVG_LAT)

Residuals:
     Min       1Q   Median       3Q      Max 
-1.59985 -0.71139  0.03531  0.73932  1.61666 

Coefficients:
              Estimate Std. Error t value Pr(>|t|)   
(Intercept) -249.68462   84.42659  -2.957  0.00882 **
YEAR           0.14519    0.04202   3.455  0.00303 **
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Residual standard error: 1.003 on 17 degrees of freedom
Multiple R-squared:  0.4125,	Adjusted R-squared:  0.378 
F-statistic: 11.94 on 1 and 17 DF,  p-value: 0.003025

                    2.5 %      97.5 %
(Intercept) -427.80915651 -71.5600814
YEAR           0.05652948   0.2338554
