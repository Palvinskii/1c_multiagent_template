# 1C query construction and verification

Apply to new and modified queries, data composition system (СКД) data sets and changes to their callers or data volumes. Use the target configuration and compatibility mode. Preserve the approved meaning across every rewrite.

## 1. Define the result

- State what one row represents, its key, expected multiplicity, dimensions, period boundaries, totals, order when significant and behavior for missing or inaccessible data. Check register periodicity, active records and balance boundaries against the actual metadata.
- Verify tables, fields, reference types, parameters and indexes in the target project. Bind values as typed parameters. For dynamic text allow only known structural fragments and validate each relevant generated variant. Follow [1C 437](https://its.1c.ru/db/content/v8std/src/300/100/i8100437.htm) for readable formatting and explicit aliases.
- Select needed fields and restrict rows at the database. Avoid per-row queries and loading an entire register to filter in BSL. For large inputs choose set processing or bounded batches with stable keys. Check omissions, duplicate processing and memory at batch boundaries.

## 2. Prove equivalence

- Predict join cardinality. For two one-to-many sources, check multiplication before summing. Aggregate to the required key first when appropriate. Do not mask an incorrect join with `РАЗЛИЧНЫЕ`. Check unmatched rows of left joins and conditions on the right table in `ГДЕ`.
- Distinguish NULL, empty references, zero and absent rows. Use defaults only when the contract equates them. For `ПЕРВЫЕ` define a deterministic order and tie handling if the selected row matters. When splitting an OR, test overlapping branches before using `ОБЪЕДИНИТЬ ВСЕ`.
- Use [virtual table parameters](https://1c-dn.com/library/using_filters_in_queries_with_virtual_tables/) for early restriction only when semantics agree. With `СрезПоследних`, filtering a non-dimension attribute inside the slice finds the latest matching record. Filtering afterwards tests the latest record overall. Check a key with an older match and a newer non-match.
- Inspect implicit joins through composite references. Narrow a type with `ВЫРАЗИТЬ` only with a justified type constraint and defined handling for other types. See [1C 654](https://its.1c.ru/db/content/v8std/src/300/200/i8100654.htm). Apply [access checks](../access/access.md) for restricted selections.

## 3. Verify execution and cost

- Review index keys, filtering selectivity, functions on search fields, repeated scans and joins to subqueries or virtual tables. Consider materializing an expensive intermediate set. Choose temporary table keys from actual joins or searches and weigh index cost against reuse. Follow [1C 655](https://its.1c.ru/db/content/v8std/src/300/200/i8100655.htm) and [1C 777](https://its.1c.ru/db/content/v8std/src/300/200/i8100777.htm). Avoid blanket rewrites or automatic indexing.
- Validate query text against target metadata before embedding when possible. Use project-aware EDT validation such as `validate_query` when available, with СКД mode for data composition. Recheck the final text and parameter binding. For СКД check generated selections, filters, grouping and totals under relevant settings.
- Compare keys, row counts, duplicates, values and totals against known outcomes on relevant small boundary cases. For optimization compare old and new results on the same inputs. For a behavior change identify expected differences.
- For high volume, repeated or slow paths compare representative runs on the same authorized test environment. Record data size, parameters, rights, platform and DBMS, query count, rows transferred, elapsed time and memory or plan evidence where available. Repeat noisy runs. Report regressions and evidence gaps. Parser success cannot establish correct results or speed. If execution is unavailable, record static findings and a reproducible pending check. Never claim a measured gain without measurements.
