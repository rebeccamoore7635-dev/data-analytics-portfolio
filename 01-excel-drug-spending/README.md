# Excel Drug Spending Analysis
Raw Data consists of: 14,536 rows/subjects, 46 columns/attributes

Attributes per subject include the following:
  - Brand name (Brnd_Name) # STR
  - Generic name (Gnrc_Name) STR
  - Total manufacturers (Tot_Mftr) INT
  - Manufacturer name (Mftr_Name) STR
  - Attributes for each individual year:
     - Total spending in [2020-2024] (Tot_Spndng_[2020-2024])
     - Total dosage units sold in [2020-2024] (Tot_Dsg_Unts_[2020-2024])
     - Total claims in [2020-2024] (Tot_Clms_[2020-2024])
     - Total benefactors in [2020-2024] (Tot_Benes_[2020-2024])
     - Average spending per dosage units (weighted) in [2020-2024] (Avg_Spnd_Per_Dsg_Unt_Wghtd_[2020-2024])
     - Average spending per claim in [2020-2024] (Avg_Spnd_Per_Clm_[2020-2024])
     - Average spending per benefactor in [2020-2024] (Avg_Spnd_Per_Bene_[2020-2024])
     - Whether or not an outlier is present in [2020-2024] (Outlier_Flag_[2020-2024])
