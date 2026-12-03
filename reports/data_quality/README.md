# Data Quality Reports

Use this folder for assessments of completeness, validity, consistency, uniqueness, and fitness for analysis. Keep one dated assessment per reviewed source version.

## Available source context

The reviewed workbook contains three principal datasets: 65,456 business records, 5,000 smart mobility observations, and 114 pedestrian-count records (record counts exclude the first row). It also includes `DQ_Summary`, `Field_Quality`, and `DQ_Findings` worksheets. The quality-sheet headers and labels are blank or unavailable in the inspected workbook, so their displayed values cannot be reliably mapped to measures or fields. No quality percentages or defect counts are asserted in this folder.

## Files

- [`data_quality_assessment_template.md`](data_quality_assessment_template.md): structured template for a repeatable assessment.

## Assessment checklist

- Record source filename, version, worksheet, extraction date, and row count.
- Confirm field names, data types, units, and expected value ranges.
- Measure missingness and duplicates using explicit definitions.
- Validate coordinates, timestamps, identifiers, and categorical values where applicable.
- Report both numerator and denominator, plus the rule used to flag a record.
- Distinguish observed defects from assumptions and unresolved questions.
- Reconcile any precomputed quality worksheet against independently computed results.
