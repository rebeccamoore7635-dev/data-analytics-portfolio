# FDA Adverse Events Analysis (SQL)

## The Data
- **Source:** [FDA Adverse Event Monitoring System (AEMS) Latest Quarterly Data Files](https://fis.fda.gov/extensions/FPD-QDE-FAERS/FPD-QDE-FAERS.html) - File type: ASCII (Raw files are not stored in this repository due to their large size)
- **Dates covered:** July-September 2026 (3rd quarter)
- **Imported tables:** `demo` (421,405 rows), `drug` (1,582,987 rows), `reac` (1,362,204 rows). Loaded into SQLite with `$` as the delimiter.

**Coulumns:**

- **Found in all three tables (demo, drug, reac):**
  - `primaryid`: Primary key across all data files; unique number for identifying FAERS reports
  - `caseid`: Number for identifying a FAERS case

- **Demographic File (demo):**
  - `primaryid`: Primary key across all data files; unique number for identifying FAERS reports
  - `caseid`: Number for identifying a FAERS case
  - `caseversion`: Safety report version number; number encounter/follow-up for the FAERS case
  - `i_f_code`: Code of inital (I) or follow-up (F) status report
  - `event_dt`: Date the adverse event occurred/began
  - `mfr_dt`: Date the manufacturer received initial information
  - `init_fda_dt`: Date the FDA received initial version of the case
  - `fda_dt`: Date the FDA received that version of the case
  - `rept_cod`: Code for type of report submitted
  - `auth_num`: Regulatory Authority's case report number, when available
  - `mfr_num`: Manufacturer's unique report identifier
  - `mfr_sndr`: Coded name of manufacturer/verbatim name of organization sending report
  - `lit_ref`: Literature reference information when available (last 500 characters)
  - `age`: Patient's age at event
  - `age_cod`: Unit abbreviation for patient's age
  - `age_grp`: Code for patient's age group
  - `sex`: Code for patient's sex
  - `e_sub`: Whether (Y/N) this report was submitted under electronic submissions procedure or manufacturer
  - `wt`: Patient's weight at event
  - `wt_cod`: Unit abbreviation for patient's weight
  - `rept_dt`: Date report was sent
  - `to_mfr`: Whether (Y/N) voluntary reporter also notified manufacturer (blank for manufacturer reports)
  - `occp_cod`: Abbreviation for reporter's type of occupation in latest version of case
  - `reporter_country`: Country of the reporter in latest version of case
  - `occr_country`: Country where event occurred
 
- **Drug File (drug):**
  - `drug_seq`: Unique number for identifying a drug for a case
  - `role_cod`: Code for drug's reported role in event
  - `drugname`: Name of medicinal product (Valid Trade Name or verbatim name)
  - `prod_ai`: Product active ingredient, when available
  - `val_vbm`: Code for source of drug name (1 for Valid Trade Name, 2 for verbatim name)
  - `route`: The route of drug administration
  - `dose_vbm`: Verbatim text for dose, frequency, and route as stated on report
  - `cum_dose_chr`: Cumulative dose to first reaction
  - `cum_dose_unit`: Cumulative dose to first reaction unit
  - `dechal`: Dechallenge code, indicating if reaction abated when drug therapy was stopped
  - `rechal`: Rechallenge code, indicating if reaction recurred when drug therapy was restarted
  - `exp_dt`: Expiration date of the drug
  - `nda_num`: NDA number
  - `dose_amt`: Amount of drug reported
  - `dose_unit`: Unit of drug dose
  - `dose_form`: Form of dose reported
  - `dose_freq`: Code for frequency
 
- **Reaction File (reac)**
  - `pt`: "Preferred Term"-level medical terminology describing the event, using the Medical Dictionary for Regulatory Activities (MedDRA)
  - `drug_rec_act`: Drug Recur Action Data populated with reaction/event information if/when the event reappears upon readministration of the drug

## Limitations
- Some data elements represented in the XML version of the data are not represented in the ASCII version of the data (which is the version I am using in this project) and vice versa. This could mean that some data fields that are present in the XML version may not be present in the ASCII version due to difference in formatting, and it is possible this could lead to a lower amount of readable data.
- Clinical caveat: Reports were submitted for any adverse event that occurred after the administration of a certain drug; this does not necessarily mean that the drug itself directly caused the adverse event.
