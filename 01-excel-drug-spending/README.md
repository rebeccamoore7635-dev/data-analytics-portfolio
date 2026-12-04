# Medicare Part D Drug Spending Analysis

## Key Takeaway
[Fill in last: one or two sentences with your main finding.]

## The Question
Which drugs drive the most Medicare Part D spending, and which are growing fastest?

## The Data
- **Source:** CMS Medicare Part D Spending by Drug (data.cms.gov)
- **Size:** 14,536 rows, 46 columns
- **Years covered:** 2020 to 2024

**Columns:**
- Brand name (`Brnd_Name`)
- Generic name (`Gnrc_Name`)
- Total manufacturers (`Tot_Mftr`)
- Manufacturer name (`Mftr_Name`)
- Yearly columns, repeated for each year 2020 to 2024:
  - Total spending (`Tot_Spndng_[year]`)
  - Total dosage units (`Tot_Dsg_Unts_[year]`)
  - Total claims (`Tot_Clms_[year]`)
  - Total beneficiaries (`Tot_Benes_[year]`)
  - Average spending per dosage unit, weighted (`Avg_Spnd_Per_Dsg_Unt_Wghtd_[year]`)
  - Average spending per claim (`Avg_Spnd_Per_Clm_[year]`)
  - Average spending per beneficiary (`Avg_Spnd_Per_Bene_[year]`)
  - Outlier flag (`Outlier_Flag_[year]`)

## Process
- Duplicated the sheet of raw data and named it 'Working Data' to apply filters.
- Kept only rows in which `Mftr_Name` is 'Overall' (3,625 of 14,536 rows) because manufacturer rows break down the same totals and would double-count spending. Copied and pasted these remaining rows into a new sheet titled 'Clean Data'.
- Blank spending values appear where a drug had no reported Part D activity that year. The CMS data dictionary doesn't explain blanks, so later years were spot-checked to confirm. Treated blanks as "no data," not $0.

## Findings
[Insert your chart screenshots here.]

## Limitations
[What the data can't tell you.]
