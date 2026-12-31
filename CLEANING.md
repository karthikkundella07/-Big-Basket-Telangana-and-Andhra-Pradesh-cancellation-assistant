# CLEANING.md

Raw source: `orders_raw.csv`. Import as UTF-8 with all nine columns explicitly set to text so no date, identifier or price is automatically changed. The raw extract contains 1,621 rows. The fixed-seed generator's regenerated database was used for control verification.

Cell references below use the raw column order: A order_id, B customer_id, C store_code, D city, E order_date, F order_value, G status, H delivery_date and I rating. Apply the formulas in helper columns, then keep values rather than overwriting the raw extract. Issue counts refer to the 1,621 raw rows before removal and can overlap.

## Issue log

| Issue | Rows | Fix, written as a formula in text |
| --- | ---: | --- |
| Repeated order_id | 21 | Flag occurrences after the first with `=COUNTIF($A$2:A2,A2)>1`. Keep the first order_id and discard the repeats. All 21 repeat rows are exact copies; no conflicting ID was found. |
| Formatted order_value (362 with a rupee sign; 66 with commas only) | 428 | Convert with `=IF(TRIM(F2)="","",IFERROR(VALUE(SUBSTITUTE(SUBSTITUTE(TRIM(F2),"₹",""),",","")),""))`. Preserve blank prices for quarantine; no additional malformed prices were present. |
| City spelling variations | 268 | `=VLOOKUP(LOWER(TRIM(D2)),CityMap,2,FALSE)`. CityMap consists of normalized lower-case lookup keys and standard city names. |
| Status spelling variations | 254 | `=IF(LOWER(TRIM(G2))="canceled","cancelled",LOWER(TRIM(G2)))`. |
| Mixed order_date styles (218 DD/MM/YYYY; 235 DD-Mon-YYYY) | 453 | ISO dates stay. DD/MM/YYYY becomes `=RIGHT(E2,4)&"-"&MID(E2,4,2)&"-"&LEFT(E2,2)`. DD-Mon-YYYY becomes `=RIGHT(E2,4)&"-"&TEXT(MONTH(DATEVALUE("1 "&MID(E2,4,3)&" 2026")),"00")&"-"&LEFT(E2,2)`. Apply the same formulas to H (delivery_date) where nonblank; keep blank dates blank. Slashed dates are DD/MM/YYYY, so 06/08/2026 is 6 August. |
| Rating outside 1 to 5 (5 zeros, 4 sixes) | 9 | `=IF(TRIM(I2)="","",IFERROR(IF(AND(VALUE(TRIM(I2))>=1,VALUE(TRIM(I2))<=5),VALUE(TRIM(I2)),""),""))`. Text ratings are converted to numbers; invalid and absent ratings become blank, never zero. |
| Impossible or missing order_value (5 negative, 2 above 100,000, 6 blank) | 13 | After numeric conversion (e.g. helper cell J2), quarantine when `=OR(J2="",J2<0,J2>100000)`. Keep the original value in the quarantine log. |

Convert order_id and nonblank customer_id to integers; preserve blank customer_id as NULL. Keep store_code as three-character text (e.g. 042). For an ISO date already in the correct format, retain the text; for any blank date, retain a genuine empty cell before exporting. Do not infer the meaning of a missing customer ID or invent a delivery date.

The INR 52,400 delivered order (20932, store 042) is valid because it is not above INR 100,000. It is retained as recorded.

## City mapping

Rule: trim spaces, lowercase, then look up the standard label. The raw variants observed are:

| Raw spellings | Standard name |
| --- | --- |
| `Hyderabad`, `hyderabad`, `HYDERABAD`, `Hyderabad ` (trailing space), `Hyderbad`, `Hyd` | Hyderabad |
| `Vijayawada`, `vijayawada ` (trailing space), `VIJAYAWADA`, `Vijayawada ` (trailing space) | Vijayawada |
| `Visakhapatnam`, `visakhapatnam`, `VISAKHAPATNAM`, `Visakhapatnam ` (trailing space), `Vizag` | Visakhapatnam |
| `Guntur` | Guntur |

Create unique normalized CityMap keys: hyderabad, hyderbad, hyd, vijayawada, visakhapatnam, vizag, guntur. The store roster also includes Warangal, but there are no raw order rows for Warangal.

Status spellings observed: `delivered`, `Delivered`, `DELIVERED`, `delivered ` become `delivered`; `cancelled`, `Cancelled`, `CANCELLED`, `cancelled `, `Canceled` become `cancelled`.

## Quarantine table (13 rows)

| order_id | Reason | order_value as imported |
| ---: | --- | --- |
| 21588 | Negative order_value | `-1150` |
| 21589 | Negative order_value | `-420` |
| 21590 | Negative order_value | `-2300` |
| 21591 | Negative order_value | `-760` |
| 21592 | Negative order_value | `-980` |
| 21593 | Above 100,000 | `9900000` |
| 21594 | Above 100,000 | `9900000` |
| 21595 | Blank order_value | (blank) |
| 21596 | Blank order_value | (blank) |
| 21597 | Blank order_value | (blank) |
| 21598 | Blank order_value | (blank) |
| 21599 | Blank order_value | (blank) |
| 21600 | Blank order_value | (blank) |

## Validation row, before and after (order_value)

The initial COUNT of the literal all-text column is 0. The before-validation helper converts only plain numeric strings to numbers, leaving formatted prices and 6 blank prices unconverted; this produces a comparable numeric count of 1,187. COUNTA is counted on the original nonblank source values (genuine blanks excluded). Negative and above-limit checks refer to parsed price values. After cleaning, paste numeric results as values and ensure blank fields are genuine blanks.

| Stage | Rows | COUNT (numeric values) | COUNTA (nonempty prices) | Negatives | Blanks | Above 100,000 | Repeated order_id rows |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Before: literal all-text import | 1,621 | 0 | 1,615 | 5 | 6 | 2 | 21 |
| Before: plain-number validation helper | 1,621 | 1,187 | 1,615 | 5 | 6 | 2 | 21 |
| After: deduplicated, converted, invalid prices quarantined | 1,587 | 1,587 | 1,587 | 0 | 0 | 0 | 0 |

Example plain-number helper: `=IF(OR(F2="",ISNUMBER(SEARCH("₹",F2)),ISNUMBER(SEARCH(",",F2))),"",VALUE(F2))`. The validation helper count is 1,187 because 428 nonblank prices contain a rupee sign or formatted commas: 1,615 - 428 = 1,187. Use COUNT on that helper and COUNTA on a source range with genuine blanks.

## Control totals (clean data)

| Total | Value |
| --- | ---: |
| Clean orders | 1,587 |
| Delivered | 1,425 |
| Cancelled | 162 |
| Cancellation rate | 10.2% |
| Delivered revenue | INR 1,249,809 |
| Cancelled order value | INR 133,486 |
| Total clean order value | INR 1,383,295 |
| Mean order value, all clean orders | INR 871.64 |
| Median order value, all clean orders | INR 596 |

Use `=COUNT(A2:A1588)` for numeric clean order IDs, `=COUNTIF(G2:G1588,"cancelled")` for cancelled orders, `=COUNTIF(G2:G1588,"delivered")` for delivered orders, `=ROUND(100*COUNTIF(G2:G1588,"cancelled")/COUNT(A2:A1588),1)` for cancellation rate, `=SUMIF(G2:G1588,"delivered",F2:F1588)` for delivered revenue, `=SUMIF(G2:G1588,"cancelled",F2:F1588)` for cancelled value, `=ROUND(AVERAGE(F2:F1588),2)` for mean, and `=MEDIAN(F2:F1588)` for median. These ranges refer to the compact, cleaned sheet with numeric IDs and prices.

The mean exceeds the median because the order-value distribution includes large valid orders, including INR 52,400. Cancelled order value is not actual profit loss.

## City by status pivot

Rows: standard city; columns: status; values: count of order_id. Include Warangal from the store roster as a zero row.

| City | Delivered | Cancelled | Total |
| --- | ---: | ---: | ---: |
| Hyderabad | 575 | 68 | 643 |
| Vijayawada | 346 | 41 | 387 |
| Visakhapatnam | 501 | 50 | 551 |
| Guntur | 3 | 3 | 6 |
| Warangal | 0 | 0 | 0 |
| **Total** | **1,425** | **162** | **1,587** |

The totals match the control totals; Warangal Hanamkonda has no orders.

## Raw count reconciliation

| Item | Rows |
| --- | ---: |
| Clean orders | 1,587 |
| Quarantined | 13 |
| Duplicates removed | 21 |
| Calculated raw rows | 1,621 |
| Actual raw rows | 1,621 |
| Difference | 0 |

Validation: 1,621 - 21 - 13 = 1,587.

## Check against ops.db

The original fixed-seed capstone data generator was run without alteration. The regenerated raw extract was independently cleaned using the stated rules, including numeric conversion, city and status spelling normalization, date conversion, rating blanks, deduplication and quarantine. All nine fields (order_id, customer_id, store_code, city, order_date, order_value, status, delivery_date and rating) in the 1,587 cleaned rows matched the regenerated `orders` table row by row, with zero differing rows and no conflicting duplicates. The raw file contains 34 more rows than that table: 21 repeats plus 13 quarantined records.

All eight replacement SQLite files were executed against the regenerated database and the control totals and reconciliation checks passed. This verification applies to the regenerated project data, not to a different or independently modified database.

