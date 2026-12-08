# Future enhancements

The following are recommendations, not work evidenced as completed in the workbook.

1. **Add provenance:** record source URLs/owners, extraction dates, licenses, update cadence, and responsible steward for each data sheet.
2. **Publish a codebook:** define each field, unit, valid range, category values, time bands (`AM`/`PM`/`MD`), `Iex`, and coordinate reference system/timezone.
3. **Reconcile quality totals:** document the 8,815 removed business rows versus 8,814 duplicates, and the 7,622-cell missingness reduction; include the exact rules and row identifiers.
4. **Preserve lineage:** retain raw inputs and versioned transformation code or a change log so cleaning can be reproduced.
5. **Review missingness:** quantify it by source, geography, and time; investigate why the May 2019 pedestrian fields are largely absent; avoid converting missing values to zero without evidence.
6. **Validate identifiers and coordinates:** preserve postal and administrative IDs as strings where appropriate; check coordinate ranges and geographic consistency against an authoritative reference.
7. **Clarify dataset linkage:** define a validated spatial/temporal linkage method only if combining business, mobility, and pedestrian data is an intended use.
8. **Add repeatable QA checks:** test schema, duplicate rules, missingness thresholds, category domains, timestamp parsing, coordinate bounds, and cross-field consistency on each refresh.
