# Limitations

- **Separate datasets:** no documented join key or relationship connects the three data tables.
- **Business missingness:** 32.52% of Borough values, 36.94% of each coordinate field, and about 39–40% of several administrative/location identifiers are missing. Analysis requiring these fields may cover a selected subset.
- **Pedestrian missingness:** 360 of 13,566 data cells are missing (2.65% overall), concentrated in the three May 2019 period fields (64/114 missing in each) and October 2020 fields. Missing does not mean zero.
- **Summary reconciliation:** business rows removed (8,815) do not equal reported duplicate rows before (8,814); business missing-cell totals fall by 7,622, with no explanation.
- **Semantics unclear:** no source, collection methods, formal definitions, category codebook, unit definitions, timezone, coordinate reference system, or quality thresholds are supplied.
- **Potentially misleading types:** numeric identifiers and ZIP codes may be read as quantities or lose leading zeros in downstream tools.
- **Temporal comparability:** pedestrian fields span 2007–2026 and have uneven availability; survey timing and comparability are undocumented. Mobility timestamps show a date/time series, but timezone and collection cadence are not stated.
- **No external validation:** the workbook alone cannot confirm factual accuracy, geographic validity, representativeness, or whether generated-looking fields reflect observed measurements.
