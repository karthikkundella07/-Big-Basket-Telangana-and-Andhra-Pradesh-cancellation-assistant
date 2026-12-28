# FACTS.md

The fact sheet. The assistant may say only what is on this sheet.
Every fact has an ID, one statement, its scope and a source file.
All figures are calculated from the regenerated `ops.db` database.

## Facts

| ID | Statement | Scope | Source |
| --- | --- | --- | --- |
| F01 | Period 1 had 700 orders, 41 cancelled: a cancellation rate of 5.9%. | All clean orders, 1 Aug to 30 Sep 2026 | `sql/01_periods.sql` |
| F02 | Period 2 had 887 orders, 121 cancelled: a cancellation rate of 13.6%. | All clean orders, 1 Oct to 30 Nov 2026 | `sql/01_periods.sql` |
| F03 | The cancellation rate rose by 7.7 percentage points (13.6 minus 5.9, using rounded rates). | Period 2 against Period 1 | `sql/01_periods.sql` |
| F04 | Value lost to cancelled orders was INR 34,250 in Period 1 and INR 99,236 in Period 2. | All clean orders, by period | `sql/01_periods.sql` |
| F05 | Delivered revenue was INR 571,318 in Period 1 and INR 678,491 in Period 2 (INR 1,249,809 in total). | All clean orders, by period | `sql/01_periods.sql` |
| F06 | Across all clean orders there were 1,587 orders, 1,425 delivered and 162 cancelled: a cancellation rate of 10.2%. | 1 Aug to 30 Nov 2026 only | `sql/01_periods.sql` |
| F07 | Period 1 reliable store rates, highest first: Banjara Hills Hub 12.2% (11 of 90), Visakhapatnam Gajuwaka 8.9% (13 of 146), Gachibowli Hub 4.5% (4 of 88), Vijayawada Central 4.4% (4 of 90), Visakhapatnam MVP Colony 4.1% (4 of 97), Ameerpet Mart 3.8% (4 of 104), Vijayawada Bypass 1.2% (1 of 85). | Reliable stores, Period 1 | `sql/02_by_store.sql` |
| F08 | Period 2 reliable store rates, highest first: Vijayawada Central 28.0% (35 of 125), Visakhapatnam MVP Colony 19.1% (22 of 115), Gachibowli Hub 17.9% (17 of 95), Banjara Hills Hub 15.7% (22 of 140), Ameerpet Mart 7.9% (10 of 126), Visakhapatnam Gajuwaka 5.7% (11 of 193), Vijayawada Bypass 1.1% (1 of 87). | Reliable stores, Period 2 | `sql/02_by_store.sql` |
| F09 | Four reliable stores were above the Period 2 cluster rate of 13.6%: Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%. | Reliable stores, Period 2 | `sql/05_vs_company.sql` |
| F10 | Two stores are below the reliability threshold of 20 orders and are not ranked. Guntur Brodipet opened on 2026-10-26 and had 0 orders in Period 1 and 6 orders in Period 2, of which 3 were cancelled. Warangal Hanamkonda opened on 2026-11-20 and had no orders in either period. | Stores below the threshold, both periods | `sql/02_by_store.sql`, `sql/08_extra_facts.sql` |
| F11 | Period 1 channel rates: app 6.6% (22 of 334), referral 6.0% (7 of 116), website 3.9% (9 of 228). Unregistered buyers had 3 cancellations out of 22 orders (13.6%) and are not ranked. | Period 1, by sign-up channel | `sql/03_by_channel.sql` |
| F12 | Period 2 channel rates: website 31.3% (86 of 275), app 6.2% (28 of 452), referral 5.5% (7 of 128). Unregistered buyers had 0 cancellations out of 32 orders (0.0%) and are not ranked. | Period 2, by sign-up channel | `sql/03_by_channel.sql` |
| F13 | Dark Store orders from website sign-ups: Period 1, 8 of 143 cancelled (5.6%); Period 2, 80 of 168 cancelled (47.6%). | Dark Store website orders, both periods | `sql/04_store_type_channel.sql` |
| F14 | Dark Store orders from app sign-ups: Period 1, 11 of 161 cancelled (6.8%); Period 2, 16 of 229 cancelled (7.0%). | Dark Store app orders, both periods | `sql/04_store_type_channel.sql` |
| F15 | Dark Store referral orders: Period 1, 2 of 51 cancelled (3.9%); Period 2, 3 of 66 cancelled (4.5%). | Dark Store referral orders, both periods | `sql/04_store_type_channel.sql` |
| F16 | Dark Store unregistered orders: Period 1, 2 of 10 cancelled (20.0%); Period 2, 0 of 18 cancelled (0.0%). These groups are not ranked. | Dark Store unregistered orders | `sql/04_store_type_channel.sql` |
| F17 | Retail Outlet website orders: Period 1, 1 of 85 cancelled (1.2%); Period 2, 6 of 107 cancelled (5.6%). | Retail Outlet website orders | `sql/04_store_type_channel.sql` |
| F18 | Retail Outlet app orders: Period 1, 11 of 173 cancelled (6.4%); Period 2, 12 of 223 cancelled (5.4%). | Retail Outlet app orders | `sql/04_store_type_channel.sql` |
| F19 | Retail Outlet referral orders: Period 1, 5 of 65 cancelled (7.7%); Period 2, 4 of 62 cancelled (6.5%). | Retail Outlet referral orders | `sql/04_store_type_channel.sql` |
| F20 | Retail Outlet unregistered orders: Period 1, 1 of 12 cancelled (8.3%); Period 2, 0 of 14 cancelled (0.0%). These groups are not ranked. | Retail Outlet unregistered orders | `sql/04_store_type_channel.sql` |
| F21 | Mean website orders per reliable Dark Store increased from 35.75 in Period 1 to 40.50 in Period 2, across four reliable Dark Stores in each period. | Reliable Dark Stores, both periods | `sql/08_extra_facts.sql` |
| F22 | Vijayawada Central Period 1 website cancellation rate was 6.5% (4 of 62), compared with 0.0% (0 of 28) for other orders. | Vijayawada Central, Period 1 | `sql/08_extra_facts.sql` |
| F23 | Vijayawada Central Period 2 website cancellation rate was 50.0% (31 of 62), compared with 6.3% (4 of 63) for other orders. | Vijayawada Central, Period 2 | `sql/08_extra_facts.sql` |
| F24 | Outside Dark Store website orders, Period 2 had 719 orders and 41 cancellations, giving a cancellation rate of 5.7%. | Period 2, including unregistered buyers | `sql/08_extra_facts.sql` |
| F25 | Dark Store website cancellations accounted for INR 67,504, or 68.0% of Period 2 cancelled order value of INR 99,236. | Period 2 cancelled order value | `sql/08_extra_facts.sql`, `sql/01_periods.sql` |
| F26 | Mean customer rating was 3.72 from 466 rated delivered orders in Period 1 and 3.77 from 558 rated delivered orders in Period 2. | Rated delivered orders only | `sql/08_extra_facts.sql` |
| F27 | Zero cancelled orders have a delivery date. | All cancelled orders | `sql/08_extra_facts.sql` |
| F28 | The NOT IN query returned 0 because the orders table contains 54 NULL customer IDs. | All registered customers | `sql/06_never_ordered.sql` |
| F29 | The corrected NOT EXISTS query found 47 registered customers who never ordered. | All registered customers | `sql/06_never_ordered.sql` |
| F30 | Average delivered spend was INR 3,149.15 across 365 registered customers with at least one delivered order. | Registered customers with delivered orders | `sql/07_high_spenders.sql` |
| F31 | 159 registered customers had delivered spending above the average delivered spend of INR 3,149.15. | Registered customers with delivered orders | `sql/07_high_spenders.sql` |
| F32 | The synthetic dataset covers 9 listed stores across 5 cities. Eight stores across four cities recorded orders. | Telangana and Andhra Pradesh cluster, 1 Aug to 30 Nov 2026 | `sql/08_extra_facts.sql`, `sql/02_by_store.sql` |
| F33 | The raw extract contained 1,621 rows. Removing 21 duplicates and quarantining 13 invalid orders produced 1,587 clean orders. | Raw and clean data | `CLEANING.md` |
| F34 | Mean clean order value was INR 871.64 and median order value was INR 596. | All clean orders | `CLEANING.md` |
| F35 | Total clean order value was INR 1,383,295, consisting of INR 1,249,809 delivered revenue and INR 133,486 cancelled order value. | All clean orders | `CLEANING.md`, `sql/01_periods.sql` |
