cd D:\data\nana\do\

*****figure 1 Main result
use D:\data\nana\do\data,clear
reghdfe ln_Energy_consumption Output_factor , absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe ln_Carbon_emission Output_factor, absorb(Unit Time) vce(cluster Unit)
est store m2
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value , absorb(Unit Time) vce(cluster Unit)
est store m3
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value , absorb(Unit Time) vce(cluster Unit)
est store m4
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m5
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired, absorb(Unit Time) vce(cluster Unit)
est store m6
esttab m1 m2 m3 m4 m5 m6 using D:\data\nana\1.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)


*****figure 1 
use D:\data\nana\do\data,clear
mkspline Output_factor0 40 Output_factor1 50 Output_factor2 60 Output_factor3 70 Output_factor4 80 Output_factor5 90 Output_factor6 = Output_factor
reghdfe ln_Energy_consumption Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m1
parmest , saving(1.dta, replace) idstr("a0") idnum(1)
reghdfe ln_Carbon_emission Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m2
parmest , saving(2.dta, replace) idstr("a1") idnum(1)
use 1.dta,clear
gen x=7 if parm=="Output_factor0"
replace  x=6 if parm=="Output_factor1"
replace  x=5 if parm=="Output_factor2"
replace  x=4 if parm=="Output_factor3"
replace  x=3 if parm=="Output_factor4"
replace  x=2 if parm=="Output_factor5"
replace  x=1 if parm=="Output_factor6"
keep if x!=.
graph twoway (rspike  max95 min95 x , fcolor("0 0 210") lcolor("0 0 210")) ///
(line estimate x, lcolor(gs10) lpattern(dash)) ///
(scatter estimate x, mcolor("0 0 210") mlcolor("0 0 210") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(7 "<40%" 6 "40-50%" 5 "50-60%" 4 "60-70%" 3 "70-80%" 2 "80-90%" 1 ">90%", labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
ylabel(-0.10 "-0.10" -0.05"-0.05"  0"0"  0.05"0.05" , labsize(*1.1) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(a):Energy consumption: Margin effect", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
graph export "figure1a.png", as(png) name("Graph") replace





use 2.dta,clear
gen x=7 if parm=="Output_factor0"
replace  x=6 if parm=="Output_factor1"
replace  x=5 if parm=="Output_factor2"
replace  x=4 if parm=="Output_factor3"
replace  x=3 if parm=="Output_factor4"
replace  x=2 if parm=="Output_factor5"
replace  x=1 if parm=="Output_factor6"
keep if x!=.
graph twoway (rspike  max95 min95 x , fcolor("213 0 0") lcolor("213 0 0")) ///
(line estimate x, lcolor(gs10) lpattern(dash)) ///
(scatter estimate x, mcolor("213 0 0") mlcolor("213 0 0") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(7 "<40%" 6 "40-50%" 5 "50-60%" 4 "60-70%" 3 "70-80%" 2 "80-90%" 1 ">90%", labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
ylabel(-0.10 "-0.10" -0.05"-0.05"  0"0"  0.05"0.05" , labsize(*1.2) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(b):Carbon emission: Margin effect", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
graph export "figure1b.png", as(png) name("Graph") replace

use D:\data\nana\do\data,clear
gen Output_factor1=1 if Output_factor<40 
gen Output_factor2=1 if Output_factor<50 & Output_factor>=40
gen Output_factor3=1 if Output_factor<60 & Output_factor>=50
gen Output_factor4=1 if Output_factor<70 & Output_factor>=60
gen Output_factor5=1 if Output_factor<80 & Output_factor>=70
gen Output_factor6=1 if Output_factor<90 & Output_factor>=80
gen Output_factor7=1 if Output_factor<100 & Output_factor>=90
gen Output_factor8=1 if Output_factor>=100 
foreach var of varlist Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Output_factor7 Output_factor8{
replace `var'=0 if `var'==.
}
reghdfe ln_Energy_consumption Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Output_factor7 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m3
parmest , saving(3.dta, replace) idstr("b0") idnum(1)
reghdfe ln_Carbon_emission Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Output_factor7 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m4
parmest , saving(4.dta, replace) idstr("b1") idnum(1)
use 3.dta,clear
gen x=7 if parm=="Output_factor1"
replace  x=6 if parm=="Output_factor2"
replace  x=5 if parm=="Output_factor3"
replace  x=4 if parm=="Output_factor4"
replace  x=3 if parm=="Output_factor5"
replace  x=2 if parm=="Output_factor6"
replace  x=1 if parm=="Output_factor7"
keep if x!=.
graph twoway (rspike  max95 min95 x , fcolor("0 0 210") lcolor("0 0 210")) ///
(line estimate x, lcolor(gs10) lpattern(dash)) ///
(scatter estimate x, mcolor("0 0 210") mlcolor("0 0 210") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(7 "<40%" 6 "40-50%" 5 "50-60%" 4 "60-70%" 3 "70-80%" 2 "80-90%" 1 "90-100%" , labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
ylabel(-0.5 "0.5" 0"0" 0.5"0.5"  1"1"  1.5"1.5"  , labsize(*1.2) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(c):Energy consumption: Exist effect", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
graph export "figure1c.png", as(png) name("Graph") replace
*******
use 4.dta,clear
gen x=7 if parm=="Output_factor1"
replace  x=6 if parm=="Output_factor2"
replace  x=5 if parm=="Output_factor3"
replace  x=4 if parm=="Output_factor4"
replace  x=3 if parm=="Output_factor5"
replace  x=2 if parm=="Output_factor6"
replace  x=1 if parm=="Output_factor7"
keep if x!=.
graph twoway (rspike  max95 min95 x , fcolor("213 0 0") lcolor("213 0 0")) ///
(line estimate x, lcolor(gs10) lpattern(dash)) ///
(scatter estimate x, mcolor("213 0 0") mlcolor("213 0 0") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(7 "<40%" 6 "40-50%" 5 "50-60%" 4 "60-70%" 3 "70-80%" 2 "80-90%" 1 "90-100%" , labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
ylabel(-0.5 "0.5" 0"0" 0.5"0.5"  1"1"  1.5"1.5"  , labsize(*1.2) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(d):Carbon emission: Exist effect", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
graph export "figure1d.png", as(png) name("Graph") replace
***********figure 2  a
use D:\data\nana\do\data,clear
gen season=1 if month=="01"
replace season=1 if month=="02"
replace season=1 if month=="03"
replace season=2 if month=="04"
replace season=2 if month=="05"
replace season=2 if month=="06"
replace season=3 if month=="07"
replace season=3 if month=="08"
replace season=3 if month=="09"
replace season=4 if month=="10"
replace season=4 if month=="11"
replace season=4 if month=="12"
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value if season==1, absorb(Unit Time) vce(cluster Unit)
est store m1
parmest , saving(1.dta, replace) idstr("纯0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value if season==1, absorb(Unit Time) vce(cluster Unit)
est store m2
parmest , saving(2.dta, replace) idstr("纯1") idnum(1) 
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==2, absorb(Unit Time) vce(cluster Unit)
est store m3
parmest , saving(3.dta, replace) idstr("非0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==2, absorb(Unit Time) vce(cluster Unit)
est store m4
parmest , saving(4.dta, replace) idstr("非1") idnum(1) 
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==3, absorb(Unit Time) vce(cluster Unit)
est store m5
parmest , saving(5.dta, replace) idstr("气0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==3, absorb(Unit Time) vce(cluster Unit)
est store m6
parmest , saving(6.dta, replace) idstr("气1") idnum(1) 
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==4, absorb(Unit Time) vce(cluster Unit)
est store m7
parmest , saving(7.dta, replace) idstr("油0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==4, absorb(Unit Time) vce(cluster Unit)
parmest , saving(8.dta, replace) idstr("油1") idnum(1)
est store m8
use 1.dta,clear
forvalues i=2/8{
append using `i'.dta
}
save season.dta,replace
use season.dta,clear
keep if parm == "Output_factor"
gen poor=substr(idstr,4,1)
destring poor,replace
gen n=1 if idstr=="纯0"
replace n=2 if idstr=="纯1"
replace n=4 if idstr=="非0"
replace n=5 if idstr=="非1"
replace n=7 if idstr=="气0"
replace n=8 if idstr=="气1"
replace n=10 if idstr=="油0"
replace n=11 if idstr=="油1"
graph twoway (rspike max95 min95 n if poor==0, fcolor("0 0 210") lcolor("0 0 210")) ///
(scatter estimate n if poor==0, mcolor("0 0 210") mlcolor("0 0 210") msymbol(circle) msize(1.2)) ///
(rspike max95 min95 n if poor==1, fcolor("213 0 0") lcolor("213 0 0")) ///
(scatter estimate n if poor==1, mcolor("213 0 0") mlcolor("213 0 0") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(1.5 "First"  4.5 "Second" 7.5 "Third" 10.4 "Forth" , labsize(*1.2) labcolor(black) axis(1) nogrid) ///
xscale(range(0 12)) ///
ylabel(-0.04 "-0.04"   -0.02 "-0.02"   -0.0 "0"  0.02 "0.02"  , labsize(*1.2) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(a)Seasonal effect", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(order( 2 4) label(2 "Energy consumption") label(4 "Carbon emission")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) 
graph export "figure2a.png",  as(png) replace

***figure 2 b

use D:\data\nana\do\data,clear
gen 单=1 if Coal_fired_unit ==1| Oil_coal_fired==1| Oil_fired==1
replace 单=0 if Gas_coal_fired_unit==1 
*****************
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired  if 单==1 , absorb(Unit Time) vce(cluster Unit)
est store m1
parmest , saving(1.dta, replace) idstr("单一0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if 单==1 , absorb(Unit Time) vce(cluster Unit)
est store m2
parmest , saving(2.dta, replace) idstr("单一1") idnum(1) 
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired  if 单==0 , absorb(Unit Time) vce(cluster Unit)
est store m3
parmest , saving(3.dta, replace) idstr("非单0") idnum(1) 
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if 单==0 , absorb(Unit Time) vce(cluster Unit)
parmest , saving(4.dta, replace) idstr("非单1") idnum(1) 
est store m4
use 1,clear
forvalues i=2/4{
append using `i'.dta
}
save Types_of_units.dta,replace
use Types_of_units.dta,clear
keep if parm == "Output_factor"
gen poor=substr(idstr,7,1)
destring poor,replace
gen n=1 if idstr=="单一0"
replace n=2 if idstr=="单一1"
replace n=4 if idstr=="非单0"
replace n=5 if idstr=="非单1"
graph twoway (rspike max95 min95 n if poor==0, fcolor("0 0 210") lcolor("0 0 210")) ///
(scatter estimate n if poor==0, mcolor("0 0 210") mlcolor("0 0 210") msymbol(circle) msize(1.2)) ///
(rspike max95 min95 n if poor==1, fcolor("213 0 0") lcolor("213 0 0")) ///
(scatter estimate n if poor==1, mcolor("213 0 0") mlcolor("213 0 0") msymbol(circle) msize(1.2)) ///
,scheme(plotplain) ///
xlab(1.5 "Fossil fuel-fired units"  4.5 "Coal and gas co-fired units" , labsize(*1.2) labcolor(black) axis(1) nogrid) ///
xscale(range(0 6)) ///
ylabel(-0.02 "-0.02"   -0.0 "0"  0.02 "0.02"  , labsize(*1.2) nogrid) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title( "(b) Types of units", pos(11) size(6)) ///
xtitle("") ///
ytitle("Estimation",size(4)) ///
graphregion(fcolor(white)) ///
legend(order( 2 4) label(2 "Energy consumption") label(4 "Carbon emission")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) 
graph export "figure2b.png",  as(png) replace
********************figure 3
use D:\data\nana\do\figure3.dta,clear
export delimited using "D:\data\nana\do\figure3.csv", replace  
*****figure 4
use D:\data\nana\do\pred_base,clear
graph twoway  (bar cumu_carbon60 year,  color("240 230 150") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon60   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon60 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(a)Base scenario-60%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export D:\data\nana\do\净3.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净3.gph",replace
graph twoway  (bar cumu_carbon50 year,  color("240 230 150") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon50   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon50 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(b)Base scenario-50%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export D:\data\nana\do\净2.png, as(png) width(600) height(900) replace

graph save "Graph" "D:\data\nana\do\净2.gph",replace

graph twoway  (bar cumu_carbon40 year,  color("240 230 150") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon40   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon40 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(c)Base scenario-40%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export  D:\data\nana\do\净1.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净1.gph",replace


 use D:\data\nana\do\pred_early,clear
graph twoway  (bar cumu_carbon60 year,  color("241 218 191") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon60   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon60 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(d)Early retirement scenario-60%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export  D:\data\nana\do\净6.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净6.gph",replace
graph twoway  (bar cumu_carbon50 year,  color("241 218 191") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon50   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon50 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(e)Early retirement scenario-50%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export  D:\data\nana\do\净5.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净5.gph",replace


graph twoway  (bar cumu_carbon40 year,  color("241 218 191") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon40   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon40 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(f)Early retirement scenario-40%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph save "Graph" "D:\data\nana\do\净4.gph",replace
graph export  D:\data\nana\do\净4.png, as(png) width(600) height(900) replace


 use D:\data\nana\do\pred_dealy,clear
graph twoway  (bar cumu_carbon60 year,  color("171 196 123") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon60   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon60 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(g)Delayed retirement-60%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export D:\data\nana\do\净9.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净9.gph",replace
graph twoway  (bar cumu_carbon50 year,  color("171 196 123") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon50   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon50 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(h)Delayed retirement-50%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export  D:\data\nana\do\净8.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净8.gph",replace


graph twoway  (bar cumu_carbon40 year,  color("171 196 123") yaxis(2) ylabel( 0 "0"  7000 "7000" 14000 "14000" , axis(2)) barw(.6)) (line increase_carbon40   year, fcolor("140 125 180") lcolor("140 125 180") yaxis(1) ylabel( 00 "0"  700 "700"  1400 "1400"  , axis(1))) (scatter increase_carbon40 year, color("140 125 180") ms(circle) msize(vsmall) yaxis(1)) ,legend(order( 1 2) label(1 "Cumulative") label(2 "Increased")  size(3.4)  color(gs3) col(3) row(3) ring(0) pos(11) rowgap(0.4) colgap(0.4) keygap(0.4) region(lcolor(white)) ) graphregion(fcolor(white)) title("(i)Delayed retirement-40%",size(4) pos(11))  xtitle("Year") ytitle("Increased carbon emission(Mt)", axis(1) margin(large)) ytitle("Cumulative carbon emission(Mt)", axis(2) margin(medlarge))  xlabel( 2023 "2023"  2030 "2030" 2040 "2040"  2050 "2050"   2060 "2060"  ) scheme(plotplain) graphregion(fcolor(white))
graph export  D:\data\nana\do\净7.png, as(png) width(600) height(900) replace
graph save "Graph" "D:\data\nana\do\净7.gph",replace

graph combine 净1.gph 净2.gph 净3.gph 净4.gph 净5.gph 净6.gph 净7.gph 净8.gph 净9.gph, row(3)  iscale(0.4)
graph export  D:\data\nana\do\figure4.png, as(png)  replace









