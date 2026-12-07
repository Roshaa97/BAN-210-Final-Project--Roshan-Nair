/* rows taken from "Auto MPG Data Set.csv" (first 20 data rows + the three rows with horsepower = ?) */
data work.auto;
  infile datalines dsd truncover;
  length horsepower $ 3 car_name $ 40;
  input mpg cylinders displacement horsepower $ weight acceleration model origin car_name $;
datalines;
18,8,307,130,3504,12,70,1,chevrolet chevelle malibu
15,8,350,165,3693,11.5,70,1,buick skylark 320
18,8,318,150,3436,11,70,1,plymouth satellite
16,8,304,150,3433,12,70,1,amc rebel sst
17,8,302,140,3449,10.5,70,1,ford torino
15,8,429,198,4341,10,70,1,ford galaxie 500
14,8,454,220,4354,9,70,1,chevrolet impala
14,8,440,215,4312,8.5,70,1,plymouth fury iii
14,8,455,225,4425,10,70,1,pontiac catalina
15,8,390,190,3850,8.5,70,1,amc ambassador dpl
15,8,383,170,3563,10,70,1,dodge challenger se
14,8,340,160,3609,8,70,1,plymouth 'cuda 340
15,8,400,150,3761,9.5,70,1,chevrolet monte carlo
14,8,455,225,3086,10,70,1,buick estate wagon (sw)
24,4,113,95,2372,15,70,3,toyota corona mark ii
22,6,198,95,2833,15.5,70,1,plymouth duster
18,6,199,97,2774,15.5,70,1,amc hornet
21,6,200,85,2587,16,70,1,ford maverick
27,4,97,88,2130,14.5,70,3,datsun pl510
26,4,97,46,1835,20.5,70,2,volkswagen 1131 deluxe sedan
25,4,98,?,2046,19,71,1,ford pinto
21,6,200,?,2875,17,74,1,ford maverick
40.9,4,85,?,1835,17.3,80,2,renault lecar deluxe
;
run;

/* Trans node score code (Trans/TRAINSCORECODE.sas) applied to the data */
data work.trans_train;
  set work.auto;
*------------------------------------------------------------*;
* TRANSFORM: cylinders , sqrt(max(cylinders-3, 0.0)/5);
*------------------------------------------------------------*;
drop Trans_SCALEVAR_1;
label SQRT_cylinders = 'Transformed cylinders';
if cylinders eq . then SQRT_cylinders = .;
else do;
Trans_SCALEVAR_1 = max(cylinders-3, 0.0)/5;
if Trans_SCALEVAR_1 >= 0 then SQRT_cylinders = Sqrt(Trans_SCALEVAR_1);
else SQRT_cylinders = .;
end;
*------------------------------------------------------------*;
* TRANSFORM: displacement , (max(displacement-68, 0.0)/387)**0.25;
*------------------------------------------------------------*;
drop Trans_SCALEVAR_2;
label PWR_displacement = 'Transformed displacement';
if displacement eq . then PWR_displacement = .;
else do;
Trans_SCALEVAR_2 = max(displacement-68, 0.0)/387;
PWR_displacement = (Trans_SCALEVAR_2)**0.25;
end;
*------------------------------------------------------------*;
* TRANSFORM: weight , sqrt(max(weight-1613, 0.0)/3527);
*------------------------------------------------------------*;
drop Trans_SCALEVAR_5;
label SQRT_weight = 'Transformed weight';
if weight eq . then SQRT_weight = .;
else do;
Trans_SCALEVAR_5 = max(weight-1613, 0.0)/3527;
if Trans_SCALEVAR_5 >= 0 then SQRT_weight = Sqrt(Trans_SCALEVAR_5);
else SQRT_weight = .;
end;
run;

proc print data=work.trans_train(obs=10);
  var car_name cylinders SQRT_cylinders displacement PWR_displacement weight SQRT_weight;
run;
