**si   table s1
use D:\data\nana\do\do\data,clear
sum2docx Energy_consumption Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value  using 1.docx, replace stats(N mean(%9.2f) sd(%9.2f) min max) landscape title("Summary statistics") 
****table s2
use D:\data\nana\do\do\data,clear
reghdfe Energy_consumption Output_factor , absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe Carbon_emission Output_factor, absorb(Unit Time) vce(cluster Unit)
est store m2
reghdfe Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value , absorb(Unit Time) vce(cluster Unit)
est store m3
reghdfe Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value , absorb(Unit Time) vce(cluster Unit)
est store m4
reghdfe Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m5
reghdfe Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired, absorb(Unit Time) vce(cluster Unit)
est store m6
esttab m1 m2 m3 m4 m5 m6 using D:\data\nana\do\2.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)

****table s3
use D:\data\nana\do\do\data,clear
reghdfe Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster company)
est store m1
reghdfe Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired, absorb(Unit Time) vce(cluster company)
est store m2
esttab m1 m2  using D:\data\nana\do\3.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)
***table s4
use D:\data\nana\do\do\data,clear
reghdfe Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time year#company) vce(cluster Unit)
est store m1
reghdfe Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired, absorb(Unit Time year#company) vce(cluster Unit)
est store m2
esttab m1 m2 using D:\data\nana\do\4.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)
*****table s5
use D:\data\nana\do\do\data,clear
mkspline Output_factor0 40 Output_factor1 50 Output_factor2 60 Output_factor3 70 Output_factor4 80 Output_factor5 90 Output_factor6 = Output_factor
reghdfe ln_Energy_consumption Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe ln_Carbon_emission Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m2
esttab m1 m2  using D:\data\nana\do\5.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)
*****table s6
use D:\data\nana\do\do\data,clear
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
reghdfe ln_Carbon_emission Output_factor1 Output_factor2 Output_factor3 Output_factor4 Output_factor5 Output_factor6 Output_factor7 Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m4
esttab m3 m4  using D:\data\nana\do\6.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)

*****************table s7
use D:\data\nana\do\do\data,clear
reghdfe ln_Energy_consumption c.Output_factor##c.Capacities Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if Capacities<0.6, absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe ln_Carbon_emission c.Output_factor##c.Capacities Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if Capacities<0.6, absorb(Unit Time) vce(cluster Unit)
est store m2
reghdfe ln_Energy_consumption c.Output_factor##c.Capacities Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if Capacities>=0.6, absorb(Unit Time) vce(cluster Unit)
est store m3
reghdfe ln_Carbon_emission c.Output_factor##c.Capacities Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if Capacities>=0.6, absorb(Unit Time) vce(cluster Unit)
est store m4
esttab m1 m2 m3 m4 using D:\data\nana\do\7.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)

*****************table s8
use D:\data\nana\do\do\data,clear
reghdfe ln_Energy_consumption c.Output_factor##c.Full_time Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe ln_Carbon_emission c.Output_factor##c.Full_time Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired , absorb(Unit Time) vce(cluster Unit)
est store m2
esttab m1 m2 using D:\data\nana\do\8.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)
*****************table s9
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
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value if season==1, absorb(Unit Time) vce(cluster Unit)
est store m2
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==2, absorb(Unit Time) vce(cluster Unit)
est store m3
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==2, absorb(Unit Time) vce(cluster Unit)
est store m4
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==3, absorb(Unit Time) vce(cluster Unit)
est store m5
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==3, absorb(Unit Time) vce(cluster Unit)
est store m6
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==4, absorb(Unit Time) vce(cluster Unit)
est store m7
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if season==4, absorb(Unit Time) vce(cluster Unit)
est store m8
esttab m1 m2 m3 m4 m5 m6  m7 m8 using D:\data\nana\do\9.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)
*****************table s10
use D:\data\nana\do\data,clear
gen 单=1 if Coal_fired_unit ==1| Oil_coal_fired==1| Oil_fired==1
replace 单=0 if Gas_coal_fired_unit==1 
*****************
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired  if 单==1 , absorb(Unit Time) vce(cluster Unit)
est store m1
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if 单==1 , absorb(Unit Time) vce(cluster Unit)
est store m2
reghdfe ln_Energy_consumption Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired  if 单==0 , absorb(Unit Time) vce(cluster Unit)
est store m3
reghdfe ln_Carbon_emission Output_factor Operating_hours Oxidation_rate Carbon_content Sulfur_content Moisture_content Lower_heating_value Coal_fired_unit Gas_coal_fired_unit Oil_coal_fired Coal_oil_gas_fired Oil_fired if 单==0 , absorb(Unit Time) vce(cluster Unit)
est store m4
esttab m1 m2 m3 m4  using D:\data\nana\do\10.csv,scalars(r2 r2_w r2_o r2_b) pr2  se  replace nogap  b(%9.4f) star(* 0.10 ** 0.05 *** 0.01)





***figure s1
use D:\data\nana\do\figures1,clear
graph twoway (rarea max95 min95 num if group =="solar", fcolor(gs13%40) lcolor(gs13%40)) (line est num if group =="solar", lcolor("0 0 210") lpattern(solid)) (scatter est num if group =="solar", mcolor("0 0 210") mlcolor("0 0 210") msymbol(circle) msize(0.8))  ///
,scheme(plotplain) ///
xlab(1 "<40%" 2 "40-50%" 3 "50-60%" 4 "60-70%" 5 "70-80%" 6 "80-90%" 7 "90%" , labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title("(a): Compared to solar energy", pos(11) size(6)) ///
xtitle("") ///
ytitle("The extra carbon(g/Kwh)",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
***************
graph export "D:\data\nana\figures2a.png",  as(png) replace
graph twoway (rarea max95 min95 num if group =="wind", fcolor(gs13%40) lcolor(gs13%40)) ///
(line est num if group =="wind", lcolor("213 0 0") lpattern(solid)) ///
(scatter est num if group =="wind", mcolor("213 0 0") mlcolor("213 0 0") msymbol(circle) msize(1.1)) ///
,scheme(plotplain) ///
xlab(1 "<40%" 2 "40-50%" 3 "50-60%" 4 "60-70%" 5 "70-80%" 6 "80-90%" 7 "90%" , labsize(*1.1) labcolor(black) axis(1) nogrid) ///
xscale(range(0 8)) ///
yline(0,lp(shortdash) lcolor(gs12) lwidth(middle)) ///
title("(b): Compared to wind energy", pos(11) size(6)) ///
xtitle("") ///
ytitle("The extra carbon(g/Kwh)",size(4)) ///
graphregion(fcolor(white)) ///
legend(off) 
graph export "D:\data\nana\figures2b.png",  as(png) replace


***figure s2
use D:\data\nana\do\ele,clear
rename 发电2023 ele2023
rename 省份 pro_name
gen coe_40=2.036743 
gen coe40_50=.5406437
gen coe50_60=0
gen coe60_70=0
gen coe70_80=0
gen coe80_90=0
gen coe90_100=0
gen coe_100=0
gen prop_40=.0001958
gen prop40_50=.0092969
gen prop50_60=.0849297
gen prop60_70=.2418247
gen prop70_80=.4184235
gen prop80_90=.1286255
gen prop90_100=.0795995
gen prop_100=.0371043
gen decline_40=.30052
gen decline40_50=.4623974
gen decline50_60=.5579336
gen decline60_70=.6572996 
gen decline70_80=.7455909
gen decline80_90=.8391295
gen decline90_100=.9482661
gen decline_100=1.0
gen wind_decline=(0.944-0.0336)
gen solar_decline=(0.944-0.0545)
gen wind_now= ((ele2023*prop_40*coe_40-ele2023*prop_40*((1-decline_40)/decline_40)*wind_decline)+(ele2023*prop40_50*coe40_50-ele2023*prop40_50*((1-decline40_50)/decline40_50)*wind_decline)+(ele2023*prop50_60*coe50_60-ele2023*prop50_60*((1-decline50_60)/decline50_60)*wind_decline)+(ele2023*prop60_70*coe60_70-ele2023*prop60_70*((1-decline60_70)/decline60_70)*wind_decline)+(ele2023*prop70_80*coe70_80-ele2023*prop70_80*((1-decline70_80)/decline70_80)*wind_decline)+(ele2023*prop80_90*coe80_90-ele2023*prop80_90*((1-decline80_90)/decline80_90)*wind_decline)+(ele2023*prop90_100*coe90_100-ele2023*prop90_100*((1-decline90_100)/decline90_100)*wind_decline))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
gen solar_now=((ele2023*prop_40*coe_40-ele2023*prop_40*((1-decline_40)/decline_40)*solar_decline)+(ele2023*prop40_50*coe40_50-ele2023*prop40_50*((1-decline40_50)/decline40_50)*solar_decline)+(ele2023*prop50_60*coe50_60-ele2023*prop50_60*((1-decline50_60)/decline50_60)*solar_decline)+(ele2023*prop60_70*coe60_70-ele2023*prop60_70*((1-decline60_70)/decline60_70)*solar_decline)+(ele2023*prop70_80*coe70_80-ele2023*prop70_80*((1-decline70_80)/decline70_80)*solar_decline)+(ele2023*prop80_90*coe80_90-ele2023*prop80_90*((1-decline80_90)/decline80_90)*solar_decline)+(ele2023*prop90_100*coe90_100-ele2023*prop90_100*((1-decline90_100)/decline90_100)*solar_decline))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
gen wind_over= ((ele2023*prop_40*coe_40)+(ele2023*prop40_50*coe40_50)+(ele2023*prop50_60*coe50_60)+(ele2023*prop60_70*coe60_70)+(ele2023*prop70_80*coe70_80)+(ele2023*prop80_90*coe80_90)+(ele2023*prop90_100*coe90_100))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
gen solar_over=((ele2023*prop_40*coe_40)+(ele2023*prop40_50*coe40_50)+(ele2023*prop50_60*coe50_60)+(ele2023*prop60_70*coe60_70)+(ele2023*prop70_80*coe70_80)+(ele2023*prop80_90*coe80_90)+(ele2023*prop90_100*coe90_100))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
gen wind_original= ((ele2023*prop_40*((1-decline_40)/decline_40)*wind_decline)+(ele2023*prop40_50*((1-decline40_50)/decline40_50)*wind_decline)+(ele2023*prop50_60*((1-decline50_60)/decline50_60)*wind_decline)+(ele2023*prop60_70*((1-decline60_70)/decline60_70)*wind_decline)+(ele2023*prop70_80*((1-decline70_80)/decline70_80)*wind_decline)+(ele2023*prop80_90*((1-decline80_90)/decline80_90)*wind_decline)+(ele2023*prop90_100*((1-decline90_100)/decline90_100)*wind_decline))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
gen solar_original=((ele2023*prop_40*((1-decline_40)/decline_40)*solar_decline)+(ele2023*prop40_50*((1-decline40_50)/decline40_50)*solar_decline)+(ele2023*prop50_60*((1-decline50_60)/decline50_60)*solar_decline)+(ele2023*prop60_70*((1-decline60_70)/decline60_70)*solar_decline)+(ele2023*prop70_80*((1-decline70_80)/decline70_80)*solar_decline)+(ele2023*prop80_90*((1-decline80_90)/decline80_90)*solar_decline)+(ele2023*prop90_100*((1-decline90_100)/decline90_100)*solar_decline))*(ele2023/(ele2023*prop_40+ele2023*prop40_50+ele2023*prop50_60+ele2023*prop60_70+ele2023*prop70_80+ele2023*prop80_90+ele2023*prop90_100+ele2023*prop_40*((1-decline_40)/decline_40)+ele2023*prop40_50*((1-decline40_50)/decline40_50)+ele2023*prop50_60*((1-decline50_60)/decline50_60)+ele2023*prop60_70*((1-decline60_70)/decline60_70)+ele2023*prop70_80*((1-decline70_80)/decline70_80)+ele2023*prop80_90*((1-decline80_90)/decline80_90)+ele2023*prop90_100*((1-decline90_100)/decline90_100)))
keep pro_name wind_now solar_now wind_over  solar_over solar_original  wind_original
drop if  pro_name=="全国"
gen  pro=340000 if pro_name=="安徽"
replace pro=110000 if pro_name=="北京"
replace pro=350000 if pro_name=="福建"
replace pro=620000 if pro_name=="甘肃"
replace pro=440000 if pro_name=="广东"
replace pro=450000 if pro_name=="广西"
replace pro=520000 if pro_name=="贵州"
replace pro=460000 if pro_name=="海南"
replace pro=130000 if pro_name=="河北"
replace pro=410000 if pro_name=="河南"
replace pro=230000 if pro_name=="黑龙江"
replace pro=420000 if pro_name=="湖北"
replace pro=430000 if pro_name=="湖南"
replace pro=220000 if pro_name=="吉林"
replace pro=320000 if pro_name=="江苏"
replace pro=360000 if pro_name=="江西"
replace pro=210000 if pro_name=="辽宁"
replace pro=150000 if pro_name=="内蒙古"
replace pro=640000 if pro_name=="宁夏"
replace pro=630000 if pro_name=="青海"
replace pro=370000 if pro_name=="山东"
replace pro=140000 if pro_name=="山西"
replace pro=610000 if pro_name=="陕西"
replace pro=310000 if pro_name=="上海"
replace pro=510000 if pro_name=="四川"
replace pro=120000 if pro_name=="天津"
replace pro=540000 if pro_name=="西藏"
replace pro=650000 if pro_name=="新疆"
replace pro=530000 if pro_name=="云南"
replace pro=330000 if pro_name=="浙江"
replace pro=500000 if pro_name=="重庆"
replace wind_now=-wind_now/(10000)
replace solar_now=-solar_now/(10000)
replace wind_over=wind_over/(10000)
replace solar_over=solar_over/(10000)
replace wind_original=wind_original/(10000)
replace solar_original=solar_original/(10000)
export delimited using "D:\data\nana\do\figure3.csv", replace  
