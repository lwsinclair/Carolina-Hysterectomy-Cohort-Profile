options obs=100;

/* ------------------------------------------------------------------ *
 * Bundle setup for Job00_cohort_profile_sas_code.sas.sas
 *
 * The upstream script reads its analytic file from an external SAS
 * library (libname ZHcheck) holding the protected patient-level
 * Carolina Hysterectomy Cohort data, then %inc's a redacted REDCap
 * formatting program. Neither the library nor the include file is in
 * the repository (PHI), so this autoexec stands in a small synthetic
 * dataset, ZHcheck.hyst_master_jm, whose columns match exactly the
 * variables the script reads: the subset flag, the categorical
 * demographics, the diagnosis / plan indicator flags, the hospital
 * identifier, and patient age. The numbers are invented; the column
 * names, types, and category labels mirror the script's expectations
 * (including the original insurance strings with embedded spaces) so
 * the published derivation logic and all four PROCs run unchanged.
 * A pipe-delimited datalines block preserves the multi-word labels.
 * ------------------------------------------------------------------ */

libname ZHcheck '.';

data ZHcheck.hyst_master_jm;
    length insurance_modified $24 marital_status $12 race_six_level $24
           county_urban_surgery $12 c_hospital $8;
    infile datalines dlm='|';
    input aim1_2_sample insurance_modified $ marital_status $
          race_six_level $ county_urban_surgery $ c_hospital $
          c_dx_anemia c_dx_endometriosis c_dx_fibroids c_dx_menorrhagia
          c_dx_pain r_plan_dysmenorrhea r_plan_menorrhagia r_plan_aub
          r_plan_fibroids r_age_hyst;
    datalines;
1|Medicaid Only|Married|White|Urban|H01|1|0|1|0|1|0|1|0|1|38
1|Medicare Only|Single|Black|Rural|H02|0|1|0|1|0|1|0|1|0|41
1|Private Insurance Only|Married|White|Urban|H03|1|1|0|0|1|0|0|1|1|33
1|Private Insurance Only|Single|Hispanic|Urban|H04|0|0|1|1|0|1|1|0|0|29
1|Self-Pay Only|Single|Black|Rural|H05|1|0|0|1|1|0|1|1|0|44
1|Tricare Only|Married|White|Urban|H06|0|1|1|0|0|1|0|0|1|36
1|Medicaid Only| |Black|Urban|H07|1|1|0|1|0|0|1|0|1|40
1|Agency Only|Married|Other|Rural|H08|0|0|1|0|1|1|0|1|0|27
1|Private Insurance Only|Married|Asian|Urban|H09|1|0|0|0|1|0|0|0|1|31
1|Private Insurance Only|Single|White|Rural|H10|0|1|1|1|0|1|1|0|0|43
1|Medicaid Only|Married|Black|Urban|H01|1|1|0|0|0|0|1|1|0|35
1|Medicare Only|Married|White|Rural|H02|0|0|1|1|1|1|0|0|1|42
1|Self-Pay Only|Single|Hispanic|Urban|H03|1|0|0|0|1|0|1|0|0|25
1|Private Insurance Only| |White|Urban|H04|0|1|1|1|0|1|0|1|1|37
1|Tricare Only|Married|Other|Rural|H05|1|1|0|0|0|0|0|1|0|39
0|Private Insurance Only|Married|White|Urban|H06|0|0|1|0|1|1|1|0|0|30
1|Medicaid Only|Single|Black|Urban|H07|1|0|0|1|0|0|1|0|1|34
1|Private Insurance Only|Married|White|Rural|H08|0|1|1|0|1|1|0|1|0|28
1|Self-Pay Only|Single|Asian|Urban|H09|1|1|0|1|0|0|0|0|1|45
1|Private Insurance Only|Married|White|Urban|H10|0|0|1|0|1|1|1|0|0|32
;
run;
