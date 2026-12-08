# Methodology

## What the workbook documents

The `DQ_Summary`, `Field_Quality`, and `DQ_Findings` tabs provide the available evidence about preparation. Per `DQ_Summary`, the business sheet decreased from 74,271 to 65,456 rows (8,815 removed); it reports 8,814 duplicate rows before and zero after. The three-row difference between removed rows and duplicate rows is visible in the summary and is not explained. The smart-mobility and pedestrian sheets retain their original row totals (5,000 and 114).

Missing cells for businesses changed from 206,788 to 199,166; the summary does not explain the difference of 7,622. Pedestrian missing cells remain 360, and smart-mobility missing cells remain zero. `DQ_Findings` says exact duplicate business rows were removed and missing values were retained; it recommends investigation or justified imputation.

## Not established by the workbook

No code, step order, deduplication key, source-to-output mapping, imputation, normalization, validation rules, or reproducibility details are included. The workbook does not explain the 3-row or 7,622-cell summary differences. Do not infer that every data-quality problem was fixed simply from the filename or summary tab.

## Reproduction

A reproducible preparation method cannot be reconstructed from this workbook alone. Obtain the original source files and transformation script or written procedure before claiming that these counts or results can be regenerated.
