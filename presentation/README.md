# Presentation folder

This folder contains a review deck built from the supplied `GeoPulse_Cleaned_Data_Quality_FIXED(1).xlsx` workbook as its sole project data source. The deck separates workbook-reported cleaning from independently profiled values, labels descriptive comparisons, and marks analysis steps not evidenced in the workbook as proposed.

## Contents

- `project_presentation.pptx` — 12-slide academic/project review presentation.
- `assets/` — PNG charts included in the deck, using descriptive filenames.

## How to use the deck

Open the PPTX in PowerPoint, Keynote, or LibreOffice Impress. Slides cover the workbook structure, field types, data quality, cleaning evidence, descriptive findings, methodology evidence, limitations, and future work. The final appendix records source sheets and key calculation definitions.

## Updating the deck

Use the same workbook as the source of truth. Recheck sheet names, headers, row counts, missing-value profiles, and audit values before changing any figure or statement. Recompute figures from the relevant data sheets, update the corresponding PNG in `assets/`, then replace the chart on its slide and refresh the appendix calculation notes. Keep proposed steps labeled as proposed; do not present them as completed implementation.

## Asset organization

`assets/` contains only figures used in the presentation. Filenames describe the subject: business rows by borough, missingness in selected location fields, mobility traffic-condition labels, matched-site pedestrian counts, and table sizes. Replace or remove unused files when revising the deck.

## Data and interpretation notes

The workbook has three distinct data tables and three quality-audit sheets. No cross-table join key or integrated workflow is documented. The pedestrian comparison in the deck uses only locations with complete values for the three May 2018 and three May 2025 fields; it is descriptive and does not establish causality or population-wide change. The business quality audit reports 8,815 rows removed versus 8,814 duplicate rows before cleaning, a one-row difference that needs reconciliation.
