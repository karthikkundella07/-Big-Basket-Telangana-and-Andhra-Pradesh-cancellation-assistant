# FACTS.md

The fact sheet. The assistant may say only what is on this sheet. There are 35 fact entries, each with an ID, statement, scope and source file. IDs F01–F33, F47 and F48 are retained to preserve existing evidence references. Former F34–F46 high-spender details are consolidated into F33; former F49–F50 order-value controls are consolidated into F48. No source values have been removed or changed. Figures were calculated using SQLite on the database regenerated from the original fixed-seed capstone script; the raw extract was independently cleaned and matched all 1,587 rows. This is synthetic data, not real BigBasket results.

Period is set by order_date. Rates are cancelled orders divided by all orders, rounded to one decimal place; changes subtract rounded rates. Only groups with at least 20 orders in the relevant period may be ranked, and unregistered orders are never ranked. Website, app and referral refer to customer sign-up channels, not the ordering interface. Value lost means order value summed over cancelled orders, not actual profit lost.

## Facts

| ID | Statement | Scope | Source |
| --- | --- | --- | --- |
| F01 | Period 1 had 700 orders, 41 cancelled: a cancellation rate of 5.9%. | All clean orders, 1 Aug to 30 Sep 2026 | `sql/01_periods.sql` |
| F02 | Period 2 had 887 orders, 121 cancelled: a cancellation rate of 13.6%. | All clean orders, 1 Oct to 30 Nov 2026 | `sql/01_periods.sql` |
| F03 | The cancellation rate rose by 7.7 points (13.6 minus 5.9, using the rounded rates). | Period 2 against Period 1, all clean orders | `sql/01_periods.sql` |
| F04 | Value lost to cancelled orders was INR 34,250 in Period 1 and INR 99,236 in Period 2. | All clean orders, by period | `sql/01_periods.sql` |
| F05 | Delivered revenue was INR 571,318 in Period 1 and INR 678,491 in Period 2 (INR 1,249,809 in total). | All clean orders, by period | `sql/01_periods.sql` |
| F06 | Across all clean orders there were 1,587 orders, 1,425 delivered and 162 cancelled: a rate of 10.2%. | All clean orders, 1 Aug to 30 Nov 2026 only | `sql/01_periods.sql` |
| F07 | Period 1 store rates, reliable stores (20 or more orders), highest first: Banjara Hills Hub 12.2% (11 of 90), Visakhapatnam Gajuwaka 8.9% (13 of 146), Gachibowli Hub 4.5% (4 of 88), Vijayawada Central 4.4% (4 of 90), Visakhapatnam MVP Colony 4.1% (4 of 97), Ameerpet Mart 3.8% (4 of 104), Vijayawada Bypass 1.2% (1 of 85). | Reliable stores, Period 1 | `sql/02_by_store.sql` |
| F08 | Period 2 store rates, reliable stores (20 or more orders), highest first: Vijayawada Central 28.0% (35 of 125), Visakhapatnam MVP Colony 19.1% (22 of 115), Gachibowli Hub 17.9% (17 of 95), Banjara Hills Hub 15.7% (22 of 140), Ameerpet Mart 7.9% (10 of 126), Visakhapatnam Gajuwaka 5.7% (11 of 193), Vijayawada Bypass 1.1% (1 of 87). | Reliable stores, Period 2 | `sql/02_by_store.sql` |
| F09 | 4 reliable stores were above the Period 2 cluster rate of 13.6%: Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%. | Reliable stores, Period 2; cluster rate = Period 2 rate over all orders | `sql/05_vs_company.sql` |
| F10 | 2 stores are below the line (under 20 orders) and are not ranked: Guntur Brodipet (opened 2026-10-26) had 0 orders in Period 1, 0 cancelled (rate undefined) and 6 orders in Period 2, 3 cancelled (50.0%; not ranked); Warangal Hanamkonda (opened 2026-11-20) had 0 orders in Period 1, 0 cancelled (rate undefined) and 0 orders in Period 2, 0 cancelled (rate undefined). | Stores below the line, both periods | `sql/02_by_store.sql`; `sql/08_extra_facts.sql` |
| F11 | Period 1 channel rates: app 6.6% (22 of 334), referral 6.0% (7 of 116), website 3.9% (9 of 228). 22 unregistered orders (no channel) had 3 cancelled (13.6%); that row is not ranked. | All clean orders, Period 1, by sign-up channel | `sql/03_by_channel.sql` |
| F12 | Period 2 channel rates: website 31.3% (86 of 275), app 6.2% (28 of 452), referral 5.5% (7 of 128). 32 unregistered orders (no channel) had 0 cancelled (0.0%); that row is not ranked. | All clean orders, Period 2, by sign-up channel | `sql/03_by_channel.sql` |
| F13 | Dark Store orders from website: Period 1, 8 of 143 cancelled (5.6%); Period 2, 80 of 168 cancelled (47.6%). | Dark Store, website, by period | `sql/04_store_type_channel.sql` |
| F14 | Dark Store orders from app: Period 1, 11 of 161 cancelled (6.8%); Period 2, 16 of 229 cancelled (7.0%). | Dark Store, app, by period | `sql/04_store_type_channel.sql` |
| F15 | Dark Store orders from referral: Period 1, 2 of 51 cancelled (3.9%); Period 2, 3 of 66 cancelled (4.5%). | Dark Store, referral, by period | `sql/04_store_type_channel.sql` |
| F16 | Dark Store orders from unregistered buyers (no channel): Period 1, 2 of 10 cancelled (20.0%) — not ranked; Period 2, 0 of 18 cancelled (0.0%) — not ranked. | Dark Store, Unregistered, by period | `sql/04_store_type_channel.sql` |
| F17 | Retail Outlet orders from website: Period 1, 1 of 85 cancelled (1.2%); Period 2, 6 of 107 cancelled (5.6%). | Retail Outlet, website, by period | `sql/04_store_type_channel.sql` |
| F18 | Retail Outlet orders from app: Period 1, 11 of 173 cancelled (6.4%); Period 2, 12 of 223 cancelled (5.4%). | Retail Outlet, app, by period | `sql/04_store_type_channel.sql` |
| F19 | Retail Outlet orders from referral: Period 1, 5 of 65 cancelled (7.7%); Period 2, 4 of 62 cancelled (6.5%). | Retail Outlet, referral, by period | `sql/04_store_type_channel.sql` |
| F20 | Retail Outlet orders from unregistered buyers (no channel): Period 1, 1 of 12 cancelled (8.3%) — not ranked; Period 2, 0 of 14 cancelled (0.0%) — not ranked. | Retail Outlet, Unregistered, by period | `sql/04_store_type_channel.sql` |
| F21 | Mean website orders per reliable Dark Store: Period 1, 35.75 across 4 stores; Period 2, 40.50 across 4 stores. | Reliable Dark Stores (20 or more total orders in the period); arithmetic mean of store website order counts | `sql/08_extra_facts.sql` |
| F22 | Vijayawada Central, Period 1: website, 6.5% (4 of 62); other orders, 0.0% (0 of 28). | Vijayawada Central, Period 1; other orders include unregistered orders | `sql/08_extra_facts.sql` |
| F23 | Vijayawada Central, Period 2: website, 50.0% (31 of 62); other orders, 6.3% (4 of 63). | Vijayawada Central, Period 2; other orders include unregistered orders | `sql/08_extra_facts.sql` |
| F24 | Outside Dark Store website orders, Period 2 had 719 orders and 41 cancellations (5.7%). | All Period 2 orders other than Dark Store website sign-ups, including unregistered buyers | `sql/08_extra_facts.sql` (section C, NULL-safe filter) |
| F25 | Period 2 Dark Store website orders accounted for INR 67,504 in cancelled order value (80 cancelled orders), or 68.0% of total Period 2 cancelled order value (INR 99,236). | Period 2, Dark Store website cancelled orders; share uses all Period 2 cancelled value | `sql/08_extra_facts.sql`; `sql/01_periods.sql` |
| F26 | Mean ratings on rated delivered orders: Period 1, 3.72 from 466 ratings; Period 2, 3.77 from 558 ratings. | Delivered orders with a valid rating (1 to 5), by period | `sql/08_extra_facts.sql` |
| F27 | 0 cancelled orders have a delivery date. | All cancelled orders | `sql/08_extra_facts.sql` |
| F28 | The unfiltered NOT IN count is 0; the orders subquery contains 54 NULL customer IDs, so unmatched comparisons evaluate to unknown. | All registered customers and all clean orders | `sql/06_never_ordered.sql` |
| F29 | The corrected NOT EXISTS query returns 47 registered customers who never ordered. | All registered customers, all clean orders | `sql/06_never_ordered.sql` |
| F30 | Registered customer IDs with no orders: 1004, 1023, 1064, 1235, 1293, 1359, 1379, 1381, 1382, 1383, 1384, 1385, 1386, 1387, 1388, 1389, 1390, 1391, 1392, 1393, 1394, 1395, 1396, 1397, 1398, 1399, 1400, 1401, 1402, 1403, 1404, 1405, 1406, 1407, 1408, 1409, 1410, 1411, 1412, 1413, 1414, 1415, 1416, 1417, 1418, 1419, 1420. | All registered customers without a matching order | `sql/06_never_ordered.sql` |
| F31 | The average delivered spend is INR 3,149.15 across 365 registered customers with at least one delivered order. | All clean delivered orders, per registered customer; zero-delivery customers excluded | `sql/07_high_spenders.sql` |
| F32 | 159 registered customers spent above the average delivered spend of INR 3,149.15. | Registered customers with at least one delivered order; compared with unrounded average | `sql/07_high_spenders.sql` |
| F33 | Above-average delivered spend (all 159 customer IDs: delivered orders / INR spent): 1377: 9 / 10,415; 1098: 10 / 10,054; 1182: 10 / 10,048; 1068: 9 / 9,297; 1199: 7 / 8,902; 1279: 9 / 8,856; 1065: 10 / 8,752; 1123: 8 / 8,599; 1318: 8 / 8,449; 1265: 7 / 8,385; 1010: 7 / 8,259; 1078: 8 / 7,766; 1340: 4 / 7,759; 1039: 6 / 7,635; 1258: 6 / 7,627; 1067: 6 / 7,502; 1242: 10 / 7,475; 1205: 6 / 7,329; 1089: 6 / 7,138; 1209: 6 / 7,118; 1050: 8 / 7,040; 1105: 6 / 6,817; 1282: 8 / 6,782; 1085: 6 / 6,728; 1091: 4 / 6,725; 1254: 7 / 6,711; 1232: 5 / 6,633; 1046: 6 / 6,543; 1292: 7 / 6,531; 1018: 8 / 6,530; 1146: 6 / 6,522; 1044: 5 / 6,493; 1006: 6 / 6,473; 1066: 5 / 6,456; 1150: 6 / 6,293; 1274: 7 / 6,288; 1271: 6 / 6,284; 1121: 6 / 6,283; 1196: 7 / 6,202; 1306: 5 / 6,067; 1270: 5 / 5,928; 1336: 8 / 5,893; 1135: 5 / 5,844; 1115: 4 / 5,794; 1234: 8 / 5,787; 1311: 5 / 5,688; 1134: 5 / 5,567; 1280: 5 / 5,545; 1124: 9 / 5,438; 1167: 6 / 5,437; 1017: 3 / 5,422; 1102: 5 / 5,416; 1333: 4 / 5,391; 1217: 7 / 5,276; 1237: 4 / 5,205; 1161: 7 / 5,192; 1043: 5 / 5,172; 1321: 3 / 5,120; 1131: 5 / 5,096; 1193: 6 / 5,070; 1243: 8 / 5,066; 1269: 5 / 4,987; 1189: 4 / 4,986; 1158: 4 / 4,950; 1188: 5 / 4,921; 1308: 5 / 4,893; 1303: 6 / 4,854; 1057: 5 / 4,702; 1058: 7 / 4,667; 1142: 4 / 4,663; 1364: 4 / 4,618; 1284: 6 / 4,609; 1154: 5 / 4,584; 1223: 6 / 4,582; 1152: 6 / 4,580; 1011: 6 / 4,515; 1019: 5 / 4,443; 1331: 5 / 4,441; 1021: 6 / 4,429; 1041: 5 / 4,372; 1249: 5 / 4,330; 1259: 6 / 4,318; 1119: 5 / 4,313; 1294: 3 / 4,313; 1069: 5 / 4,280; 1319: 4 / 4,255; 1177: 4 / 4,232; 1380: 3 / 4,216; 1083: 3 / 4,169; 1354: 5 / 4,165; 1012: 4 / 4,157; 1164: 4 / 4,149; 1194: 2 / 4,093; 1360: 5 / 4,070; 1020: 5 / 4,057; 1202: 4 / 4,054; 1252: 5 / 3,991; 1218: 5 / 3,984; 1116: 7 / 3,978; 1219: 5 / 3,972; 1075: 4 / 3,970; 1195: 7 / 3,965; 1192: 2 / 3,906; 1037: 3 / 3,897; 1370: 3 / 3,876; 1079: 4 / 3,854; 1229: 6 / 3,835; 1288: 4 / 3,804; 1283: 3 / 3,795; 1356: 4 / 3,789; 1036: 5 / 3,778; 1063: 2 / 3,770; 1373: 3 / 3,747; 1038: 7 / 3,711; 1179: 4 / 3,700; 1247: 4 / 3,682; 1291: 5 / 3,663; 1056: 2 / 3,648; 1262: 6 / 3,624; 1307: 6 / 3,591; 1175: 3 / 3,587; 1298: 5 / 3,584; 1120: 5 / 3,581; 1369: 4 / 3,559; 1026: 5 / 3,557; 1077: 5 / 3,539; 1371: 3 / 3,469; 1290: 3 / 3,437; 1109: 4 / 3,434; 1186: 3 / 3,431; 1003: 3 / 3,427; 1228: 5 / 3,426; 1348: 5 / 3,422; 1313: 5 / 3,411; 1353: 4 / 3,403; 1267: 3 / 3,399; 1344: 4 / 3,382; 1138: 5 / 3,371; 1246: 3 / 3,361; 1299: 4 / 3,356; 1073: 3 / 3,343; 1352: 4 / 3,331; 1133: 4 / 3,317; 1317: 8 / 3,316; 1378: 8 / 3,311; 1248: 4 / 3,306; 1198: 4 / 3,301; 1062: 3 / 3,299; 1264: 3 / 3,289; 1295: 5 / 3,258; 1366: 5 / 3,252; 1028: 5 / 3,248; 1170: 4 / 3,228; 1372: 7 / 3,223; 1093: 7 / 3,218; 1118: 4 / 3,203; 1030: 5 / 3,194; 1257: 3 / 3,177; 1216: 4 / 3,165. | All clean delivered orders; complete high-spender result, rows 1–159 | `sql/07_high_spenders.sql` |
| F47 | The scope is the synthetic Telangana and Andhra Pradesh cluster, 9 listed stores in 5 cities; 8 stores in 4 cities actually recorded orders between 1 Aug and 30 Nov 2026. | Store roster and clean orders; not a full-year or national dataset | `sql/08_extra_facts.sql`; `sql/02_by_store.sql` |
| F48 | The raw extract contains 1,621 rows; removing 21 duplicate orders and quarantining 13 invalid order values leaves 1,587 clean orders. Mean order value is INR 871.64 and median order value is INR 596. Total clean order value is INR 1,383,295: INR 1,249,809 delivered and INR 133,486 cancelled. | Raw extract reconciliation and all clean order-value controls | `CLEANING.md`; `sql/01_periods.sql` |

## Reconciliation

All differences below were computed from the regenerated dataset; every difference is 0.

| Check | Calculated value | Control value | Difference |
| --- | ---: | ---: | ---: |
| Raw rows less duplicates and quarantined rows | 1,587 | 1,587 | 0 |
| Clean order count (raw cleaning vs database) | 1,587 | 1,587 | 0 |
| Delivered orders (raw cleaning vs database) | 1,425 | 1,425 | 0 |
| Cancelled orders (raw cleaning vs database) | 162 | 162 | 0 |
| Delivered revenue INR (raw cleaning vs database) | 1,249,809 | 1,249,809 | 0 |
| Cancelled value INR (raw cleaning vs database) | 133,486 | 133,486 | 0 |
| Total clean value INR | 1,383,295 | 1,383,295 | 0 |
| Two-period order total | 1,587 | 1,587 | 0 |
| Two-period cancellations | 162 | 162 | 0 |
| Two-period delivered revenue INR | 1,249,809 | 1,249,809 | 0 |
| Two-period cancelled value INR | 133,486 | 133,486 | 0 |
| P1 store order count | 700 | 700 | 0 |
| P1 store cancelled count | 41 | 41 | 0 |
| P1 channel order count | 700 | 700 | 0 |
| P1 channel cancelled count | 41 | 41 | 0 |
| P1 store type/channel order count | 700 | 700 | 0 |
| P1 store type/channel cancelled count | 41 | 41 | 0 |
| P2 store order count | 887 | 887 | 0 |
| P2 store cancelled count | 121 | 121 | 0 |
| P2 channel order count | 887 | 887 | 0 |
| P2 channel cancelled count | 121 | 121 | 0 |
| P2 store type/channel order count | 887 | 887 | 0 |
| P2 store type/channel cancelled count | 121 | 121 | 0 |
| P2 Dark Store website plus other order count | 887 | 887 | 0 |
| P2 Dark Store website plus other cancellation count | 121 | 121 | 0 |
| P2 Dark Store website plus other cancelled value INR | 99,236 | 99,236 | 0 |
| Registered customer count (ordered + never ordered) | 420 | 420 | 0 |

## Cannot answer

| Question type | Missing field or evidence |
| --- | --- |
| Why did an order get cancelled? | Cancellation reason or event log. |
| Did new offers cause cancellations? | Promotion exposure, discount history and causal comparison. |
| Did app sign-ups change behaviour after an offer? | Offer timing and customer exposure; sign-up channel is not proof of offer use. |
| Is a particular store manager responsible? | Manager actions, staffing, dispatch records and causal evidence; a manager name alone is not evidence of fault. |
| Did slow delivery cause cancellations? | Promised delivery time, actual dispatch time, delivery duration and cancellation reason. |
| What is the full-year 2026 cancellation rate? | Order observations outside 1 Aug–30 Nov 2026. |
| What will the December cancellation rate be? | Future observations or validated forecasting model. |
| How does Bengaluru or another cluster compare? | Orders from the comparison cluster. |
| Is Guntur Brodipet the worst store? | Reliable sample of at least 20 orders in the period; the existing group must not be ranked. |
| What is Warangal Hanamkonda’s cancellation rate? | Nonzero order denominator; it is a listed store but has zero orders in both periods. |
| Were stock-outs responsible? | SKU availability, inventory and stock-out event records. |
| Were payment failures responsible? | Payment status and gateway failure reason. |
| How long were cancelled orders delayed? | Promised time, dispatch time, cancellation time and delivery time. |

## SQL reproducibility note

Section C of `sql/08_extra_facts.sql` retains NULL customer channels using `AND NOT (s.store_type = 'Dark Store' AND COALESCE(c.sign_up_channel, '') = 'website')`. It returns 719 orders (including unregistered buyers), 41 cancellations and 5.7%. Section D reports the value share using the Period 2 cancelled order value of INR 99,236, which matches `sql/01_periods.sql`.

For scope, count the full store roster using the stores table; the order table counts only active stores. Customer IDs in the high-spender rows identify the query results without repeating synthetic names.

