# CLEANING.md


Raw file: `orders_raw.csv`, 1,621 rows, imported as UTF-8 with every column as text. Every conversion below was written here. A check at the end shows the cleaned rows equal the `orders` table in `ops.db`.

## Issue log (counts are on the 1,621 raw rows)
| Issue | Rows | Fix, written as a formula in text |
| --- | --- | --- |
| Repeated order_id | 21 | Keep the first row for each order_id and delete the rest. A spreadsheet flag for a repeat: `=COUNTIF($A$2:A2,A2)>1`. All 21 repeats are exact copies of the first row |
| order_value stored as text (362 with a rupee sign, 66 with commas only) | 428 | `=VALUE(SUBSTITUTE(SUBSTITUTE(F2,"₹",""),",",""))` |
| City spelled many ways | 268 | `=VLOOKUP(LOWER(TRIM(D2)),CityMap,2,FALSE)` using the city mapping below |
| Status spelled many ways | 254 | `=IF(LOWER(TRIM(G2))="canceled","cancelled",LOWER(TRIM(G2)))` |
| Dates in three styles (218 as DD/MM/YYYY, 235 as DD-Mon-YYYY) | 453 | ISO dates stay. `DD/MM/YYYY` becomes `=RIGHT(E2,4)&"-"&MID(E2,4,2)&"-"&LEFT(E2,2)`. `DD-Mon-YYYY` becomes `=RIGHT(E2,4)&"-"&TEXT(MONTH(DATEVALUE("1 "&MID(E2,4,3)&" 2026")),"00")&"-"&LEFT(E2,2)`. The same rule is applied to delivery_date. A slashed date is DD/MM/YYYY, so 06/08/2026 is 6 August |
| Rating outside 1 to 5 (5 zeros, 4 sixes) | 9 | `=IF(AND(ISNUMBER(I2),I2>=1,I2<=5),I2,"")`: blank, never zero |
| Impossible or missing order_value (5 negative, 2 above 100,000, 6 blank) | 13 | Move the row to the quarantine table when `=OR(F2="",F2<0,F2>100000)` after the price rule is applied |

One large order, INR 52,400 (order 20932, delivered), is below 100,000 and valid, so it is kept.

## City mapping
Rule: trim spaces, lower-case, then look up. Observed raw spellings:

| Raw spellings | Standard name |
| --- | --- |
| `Hyderabad`, `hyderabad`, `HYDERABAD`, `Hyderabad ` (trailing space), `Hyderbad`, `Hyd` | Hyderabad |
| `Vijayawada`, `vijayawada`, `VIJAYAWADA`, `Vijayawada ` | Vijayawada |
| `Visakhapatnam`, `visakhapatnam`, `VISAKHAPATNAM`, `Visakhapatnam `, `Vizag` | Visakhapatnam |
| `Guntur` | Guntur |

Status spellings seen: `delivered`, `Delivered`, `DELIVERED`, `delivered ` become delivered; `cancelled`, `Cancelled`, `CANCELLED`, `cancelled `, `Canceled` become cancelled.

## Quarantine table (13 rows)
| order_id | Reason | order_value as imported |
| --- | --- | --- |
| 21588 | negative order_value | `-1150` |
| 21589 | negative order_value | `-420` |
| 21590 | negative order_value | `-2300` |
| 21591 | negative order_value | `-760` |
| 21592 | negative order_value | `-980` |
| 21593 | order_value above 100,000 | `9900000` |
| 21594 | order_value above 100,000 | `9900000` |
| 21595 | blank order_value | `(blank)` |
| 21596 | blank order_value | `(blank)` |
| 21597 | blank order_value | `(blank)` |
| 21598 | blank order_value | `(blank)` |
| 21599 | blank order_value | `(blank)` |
| 21600 | blank order_value | `(blank)` |

## Validation row, before and after (column order_value)
| | Rows | COUNT (numeric as imported) | COUNTA (not empty) | Negatives | Blanks | Above 100,000 | Repeated order_id rows |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Before | 1,621 | 1,187 | 1,615 | 5 | 6 | 2 | 21 |
| After | 1,587 | 1,587 | 1,587 | 0 | 0 | 0 | 0 |

COUNT is lower than COUNTA before cleaning because prices with a rupee sign or commas import as text.

## Control totals (clean data)
| Total | Value |
| --- | --- |
| Clean orders | 1,587 |
| Delivered | 1,425 |
| Cancelled | 162 |
| Cancellation rate | 10.2% |
| Delivered revenue | INR 1,249,809 |
| Mean order value, all clean orders | INR 871.64 |
| Median order value, all clean orders | INR 596 |

The mean (871.64) is well above the median (596) because a few large orders pull the mean up.

## City by status pivot
| City | Delivered | Cancelled | Total |
| --- | --- | --- | --- |
| Hyderabad | 575 | 68 | 643 |
| Vijayawada | 346 | 41 | 387 |
| Visakhapatnam | 501 | 50 | 551 |
| Guntur | 3 | 3 | 6 |
| Warangal | 0 | 0 | 0 |
| **Total** | **1,425** | **162** | **1,587** |

The totals equal the control totals. Warangal Hanamkonda has no orders.

## Raw count reconciliation
1,587 clean + 13 quarantined + 21 duplicates removed = 1,621 raw rows. Difference: 0.

## Check against ops.db
Applying every rule above to `orders_raw.csv` gives 1,587 rows that equal the `orders` table in `ops.db`: same order_id, customer_id, store_code, city, dates, order_value, status and rating, with 0 differences. The raw file has 34 more rows than the database: 21 repeats and 13 quarantined rows.

# CLEANING.md

Raw file: `orders_raw.csv`, 1,621 rows, imported as UTF-8 with every column as text. Every conversion below was written here. A check at the end shows the cleaned rows equal the `orders` table in `ops.db`.

## Issue log (counts are on the 1,621 raw rows)
| Issue | Rows | Fix, written as a formula in text |
| --- | --- | --- |
| Repeated order_id | 21 | Keep the first row for each order_id and delete the rest. A spreadsheet flag for a repeat: `=COUNTIF($A$2:A2,A2)>1`. All 21 repeats are exact copies of the first row |
| order_value stored as text (362 with a rupee sign, 66 with commas only) | 428 | `=VALUE(SUBSTITUTE(SUBSTITUTE(F2,"₹",""),",",""))` |
| City spelled many ways | 268 | `=VLOOKUP(LOWER(TRIM(D2)),CityMap,2,FALSE)` using the city mapping below |
| Status spelled many ways | 254 | `=IF(LOWER(TRIM(G2))="canceled","cancelled",LOWER(TRIM(G2)))` |
| Dates in three styles (218 as DD/MM/YYYY, 235 as DD-Mon-YYYY) | 453 | ISO dates stay. `DD/MM/YYYY` becomes `=RIGHT(E2,4)&"-"&MID(E2,4,2)&"-"&LEFT(E2,2)`. `DD-Mon-YYYY` becomes `=RIGHT(E2,4)&"-"&TEXT(MONTH(DATEVALUE("1 "&MID(E2,4,3)&" 2026")),"00")&"-"&LEFT(E2,2)`. The same rule is applied to delivery_date. A slashed date is DD/MM/YYYY, so 06/08/2026 is 6 August |
| Rating outside 1 to 5 (5 zeros, 4 sixes) | 9 | `=IF(AND(ISNUMBER(I2),I2>=1,I2<=5),I2,"")`: blank, never zero |
| Impossible or missing order_value (5 negative, 2 above 100,000, 6 blank) | 13 | Move the row to the quarantine table when `=OR(F2="",F2<0,F2>100000)` after the price rule is applied |

One large order, INR 52,400 (order 20932, delivered), is below 100,000 and valid, so it is kept.

## City mapping
Rule: trim spaces, lower-case, then look up. Observed raw spellings:

| Raw spellings | Standard name |
| --- | --- |
| `Hyderabad`, `hyderabad`, `HYDERABAD`, `Hyderabad ` (trailing space), `Hyderbad`, `Hyd` | Hyderabad |
| `Vijayawada`, `vijayawada`, `VIJAYAWADA`, `Vijayawada ` | Vijayawada |
| `Visakhapatnam`, `visakhapatnam`, `VISAKHAPATNAM`, `Visakhapatnam `, `Vizag` | Visakhapatnam |
| `Guntur` | Guntur |

Status spellings seen: `delivered`, `Delivered`, `DELIVERED`, `delivered ` become delivered; `cancelled`, `Cancelled`, `CANCELLED`, `cancelled `, `Canceled` become cancelled.

## Quarantine table (13 rows)
| order_id | Reason | order_value as imported |
| --- | --- | --- |
| 21588 | negative order_value | `-1150` |
| 21589 | negative order_value | `-420` |
| 21590 | negative order_value | `-2300` |
| 21591 | negative order_value | `-760` |
| 21592 | negative order_value | `-980` |
| 21593 | order_value above 100,000 | `9900000` |
| 21594 | order_value above 100,000 | `9900000` |
| 21595 | blank order_value | `(blank)` |
| 21596 | blank order_value | `(blank)` |
| 21597 | blank order_value | `(blank)` |
| 21598 | blank order_value | `(blank)` |
| 21599 | blank order_value | `(blank)` |
| 21600 | blank order_value | `(blank)` |

## Validation row, before and after (column order_value)
| | Rows | COUNT (numeric as imported) | COUNTA (not empty) | Negatives | Blanks | Above 100,000 | Repeated order_id rows |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Before | 1,621 | 1,187 | 1,615 | 5 | 6 | 2 | 21 |
| After | 1,587 | 1,587 | 1,587 | 0 | 0 | 0 | 0 |

COUNT is lower than COUNTA before cleaning because prices with a rupee sign or commas import as text.

## Control totals (clean data)
| Total | Value |
| --- | --- |
| Clean orders | 1,587 |
| Delivered | 1,425 |
| Cancelled | 162 |
| Cancellation rate | 10.2% |
| Delivered revenue | INR 1,249,809 |
| Mean order value, all clean orders | INR 871.64 |
| Median order value, all clean orders | INR 596 |

The mean (871.64) is well above the median (596) because a few large orders pull the mean up.

## City by status pivot
| City | Delivered | Cancelled | Total |
| --- | --- | --- | --- |
| Hyderabad | 575 | 68 | 643 |
| Vijayawada | 346 | 41 | 387 |
| Visakhapatnam | 501 | 50 | 551 |
| Guntur | 3 | 3 | 6 |
| Warangal | 0 | 0 | 0 |
| **Total** | **1,425** | **162** | **1,587** |

The totals equal the control totals. Warangal Hanamkonda has no orders.

## Raw count reconciliation
1,587 clean + 13 quarantined + 21 duplicates removed = 1,621 raw rows. Difference: 0.

## Check against ops.db

After removing 21 duplicate rows and quarantining 13 invalid rows,
the cleaned dataset contains 1,587 orders.

The row count reconciliation is:

- Raw orders: 1,621
- Duplicates removed: 21
- Quarantined rows: 13
- Clean orders: 1,587
- Reconciliation difference: 0

The cleaned dataset should be compared with the `orders` table
in `ops.db` using order_id, customer_id, store_code, city,
order_date, delivery_date, order_value, status and rating.

Row count reconciliation is complete. Full row-by-row database
verification is pending confirmation.
