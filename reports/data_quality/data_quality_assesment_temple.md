# Data Quality Assessment — [Dataset / Worksheet]

## 1. Executive summary

[Summarize the assessment scope and the most consequential verified issues. If not yet assessed, state that plainly.]

## 2. Scope and method

- **Fields assessed:** [list]
- **Rules and thresholds:** [define each rule]
- **Missing-value treatment:** [blank, null, sentinel, etc.]
- **Duplicate definition:** [fields used to identify a duplicate]
- **Validation approach:** [script/query and reproducibility details]

## 3. Quality results

| Dimension / check | Rule | Flagged records (n) | Records checked (N) | Rate | Severity / impact | Evidence |
|---|---|---:|---:|---:|---|---|
| Completeness | [field-specific rule] | [n] | [N] | [n/N] | [impact] | [query/link] |
| Validity | [range/type rule] | [n] | [N] | [n/N] | [impact] | [query/link] |
| Uniqueness | [key definition] | [n] | [N] | [n/N] | [impact] | [query/link] |
| Consistency | [cross-field rule] | [n] | [N] | [n/N] | [impact] | [query/link] |
| Geospatial / temporal | [coordinate/time rule] | [n] | [N] | [n/N] | [impact] | [query/link] |

Use `Not assessed` for checks that were not run. Do not enter zero unless the check was run and returned zero.

## 4. Verified issues and disposition

| Issue ID | Field(s) | Evidence and examples | Impact on analysis | Proposed action | Owner | Status |
|---|---|---|---|---|---|---|
| [DQ-01] | [fields] | [reproducible evidence] | [specific consequence] | [action] | [owner] | [open/resolved/deferred] |

## 5. Limitations and unresolved questions

- [Known coverage, schema, representativeness, or documentation limits]
- [Questions requiring source-owner confirmation]

## 6. Recommendation

[State whether the dataset is fit for the intended analysis, conditionally fit, or not yet assessable. Tie the conclusion to results above.]

## 7. Reproducibility

- **Code/query:** [path or link]
- **Run date and environment:** [details]
- **Output artifact:** [path or link]
