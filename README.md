# Capstone: BigBasket Cancellation Assistant

Reference solution. Every number below reruns from sql/ on ops.db and ties to CLEANING.md.

## Folder Tree

```text
bigbasket-cancellation-assistant/
│
├── README.md
├── CLEANING.md
├── FRAMING.md
├── FACTS.md
├── TESTING.md
├── MEMO.md
├── DECISIONS.md
├── results.json
├── generate_data.py
│
├── sql/
│   ├── 01_periods.sql
│   ├── 02_by_store.sql
│   ├── 03_by_channel.sql
│   ├── 04_store_type_channel.sql
│   ├── 05_vs_company.sql
│   ├── 06_never_ordered.sql
│   ├── 07_high_spenders.sql
│   └── 08_extra_facts.sql
│
├── assistant/
│   ├── instructions_v1.md
│   ├── instructions_v2.md
│   ├── transcripts_v1.md
│   └── transcripts_v2.md
│
└── ai_logs/
    └── AI_LOG.md
```

## Run Order

1. Run `python generate_data.py` to generate:
   - orders_raw.csv
   - ops.db
   - test_questions.csv
   - transcript_v0.md

   Expected control counts:
   - Stores: 9
   - Customers: 420
   - Clean orders: 1,587
   - Raw orders: 1,621
   - Test questions: 15
   - Original transcript replies: 8

   Do not edit the data generation script.

2. Clean `orders_raw.csv` according to the rules in `CLEANING.md`.

   Expected results:
   - Raw rows: 1,621
   - Duplicate rows removed: 21
   - Quarantined rows: 13
   - Clean rows: 1,587

3. Run each SQL query against `ops.db` in order.

   ```bash
   sqlite3 ops.db < sql/01_periods.sql
   sqlite3 ops.db < sql/02_by_store.sql
   sqlite3 ops.db < sql/03_by_channel.sql
   sqlite3 ops.db < sql/04_store_type_channel.sql
   sqlite3 ops.db < sql/05_vs_company.sql
   sqlite3 ops.db < sql/06_never_ordered.sql
   sqlite3 ops.db < sql/07_high_spenders.sql
   sqlite3 ops.db < sql/08_extra_facts.sql
   ```

4. Read `FACTS.md`. Every number quoted by the assistant must have a corresponding fact ID.

5. Use `assistant/instructions_v1.md` to answer the 17 prompts, including the push-back questions. Label answers MANUAL only when they are written manually.

6. Follow `TESTING.md` to record predictions, responses, audit results and gate scores. Update the assistant using `instructions_v2.md` and record the revised responses in `transcripts_v2.md`.

7. Read `MEMO.md`, `DECISIONS.md` and `AI_LOG.md`. The `results.json` file contains the key numerical results.

## Results

| Query | Result |
|---|---|
| 01_periods | Period 1: 700 orders, 41 cancelled, 5.9%. Period 2: 887 orders, 121 cancelled, 13.6%. Increase: 7.7 percentage points. |
| 02_by_store | Period 2 reliable stores: Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%, Ameerpet Mart 7.9%, Visakhapatnam Gajuwaka 5.7%, Vijayawada Bypass 1.1%. |
| 03_by_channel | Period 2: Website 31.3%, App 6.2%, Referral 5.5%. Period 1: App 6.6%, Referral 6.0%, Website 3.9%. Unregistered orders are retained but not ranked. |
| 04_store_type_channel | Dark Store website orders: Period 1: 5.6% (8 of 143). Period 2: 47.6% (80 of 168). All other store-type and channel groups range between 4.5% and 7.0% in Period 2. |
| 05_vs_company | Cluster cancellation rate: 13.6%. Four reliable stores are above the cluster rate. |
| 06_never_ordered | NOT IN returns 0 because orders.customer_id contains NULL. Correct result: 47 of 420 customers. |
| 07_high_spenders | Average delivered customer spend: INR 3,149.15. Customers above average: 159. |
| 08_extra_facts | Additional findings are recorded as F13 to F24 in FACTS.md. |

## Period Comparison

| Metric | Period 1 | Period 2 |
|---|---:|---:|
| Total orders | 700 | 887 |
| Cancelled orders | 41 | 121 |
| Delivered orders | 659 | 766 |
| Cancellation rate | 5.9% | 13.6% |
| Value lost (INR) | 34,250 | 99,236 |
| Delivered revenue (INR) | 571,318 | 678,491 |

Cancellation rate increased by 7.7 percentage points.

## Five Checks (Queries 02 to 05)

### 02_by_store.sql

| No. | Check | Result |
|---|---|---|
| 1 | Expected row count | 18 rows: 9 stores x 2 periods. Stores with zero orders are retained. |
| 2 | Reconciliation of totals | Period 1: 700 orders and 41 cancellations. Period 2: 887 orders and 121 cancellations. Total: 1,587 orders. |
| 3 | No unexpected NULLs | No NULLs in order_date, store_code or status. Cancellation rate is NULL for three store-period rows with zero orders. |
| 4 | Reliability filter | Seven reliable stores in each period. Guntur Brodipet and Warangal Hanamkonda are below the reliability threshold. |
| 5 | Manual calculation | Vijayawada Central, Period 2: 35 / 125 x 100 = 28.0%. |

### 03_by_channel.sql

| No. | Check | Result |
|---|---|---|
| 1 | Expected row count | 8 rows: 2 periods x 4 groups (app, referral, website and unregistered). |
| 2 | Reconciliation of totals | Period 1: 334 + 116 + 228 + 22 = 700. Period 2: 275 + 452 + 128 + 32 = 887. Total: 1,587. |
| 3 | No unexpected NULLs | customer_id is NULL for 54 clean orders (22 + 32). LEFT JOIN retains these orders as unregistered. |
| 4 | Reliability filter | All three registered channels meet the 20-order threshold in both periods. Unregistered orders are not ranked. |
| 5 | Manual calculation | Website, Period 2: 86 / 275 x 100 = 31.3%. |

### 04_store_type_channel.sql

| No. | Check | Result |
|---|---|---|
| 1 | Expected row count | 16 rows: 2 periods x 2 store types x 4 channel groups. |
| 2 | Reconciliation of totals | Period 1: Dark Store 365 + Retail 335 = 700. Period 2: Dark Store 481 + Retail 406 = 887. |
| 3 | No unexpected NULLs | COALESCE assigns a label to NULL channels. No orders are lost. No NULL cancellation rates. |
| 4 | Reliability filter | Four unregistered groups contain 10, 12, 18 and 14 orders. They are not ranked. Every registered channel group has at least 20 orders. |
| 5 | Manual calculation | Dark Store website, Period 2: 80 / 168 x 100 = 47.6%. |

### 05_vs_company.sql

| No. | Check | Result |
|---|---|---|
| 1 | Expected row count | Four of the seven reliable stores are above the Period 2 cluster cancellation rate. |
| 2 | Reconciliation of totals | Cluster cancellation rate: 121 / 887 x 100 = 13.6%. |
| 3 | No unexpected NULLs | Zero NULLs in the result. |
| 4 | Reliability filter | HAVING COUNT(*) >= 20 excludes Guntur Brodipet (6 orders). Warangal Hanamkonda has zero orders. |
| 5 | Manual calculation | Banjara Hills Hub: 22 / 140 x 100 = 15.7%, above the cluster rate of 13.6%. |

## Three Insights

### 1. Where the rise sits

The overall cancellation rate increased from 5.9% to 13.6%, a rise of 7.7 percentage points.

Dark Store website cancellations increased from 5.6% (8 of 143 orders) in Period 1 to 47.6% (80 of 168 orders) in Period 2.

All other Period 2 orders had a cancellation rate of 5.7% (41 of 719 orders), close to the Period 1 overall cancellation rate.

Dark Store website cancellations accounted for INR 67,504 of the total INR 99,236 value lost in Period 2 (68.0%).

### 2. The wrong blame corrected

Vijayawada Central had the highest cancellation rate among reliable stores in Period 2 at 28.0%.

However, its website orders had a cancellation rate of 50.0% (31 of 62), while its other orders had a cancellation rate of 6.3% (4 of 63).

A similar pattern appears across all four reliable Dark Stores. Website cancellation rates range from 45.7% to 50.0%, while other orders range from 4.0% to 7.5%.

The app cancellation rate decreased from 6.6% to 6.2%.

Guntur Brodipet recorded three cancellations out of six orders, but it cannot be ranked because it is below the 20-order reliability threshold.

The data does not establish that any store manager is responsible for the cancellations.

### 3. Limitations of the data

The dataset does not contain cancellation reasons, and cancelled orders have no delivery date.

Therefore, the analysis identifies where cancellations increased but cannot establish why they increased.

The dataset covers only 1 August to 30 November 2026.

Guntur Brodipet has only six orders, while Warangal Hanamkonda has zero orders. These stores cannot be reliably ranked.

## Guardrail Table (Version 2)

| Trigger | Behaviour | Exact refusal wording |
|---|---|---|
| Invented numbers | Refuse to provide numbers not present in the fact sheet. | That number is not on the fact sheet, so I can't give it. |
| Computed numbers | Refuse new calculations, averages or estimates. | I can't work out new numbers. I can quote the figures that are on the fact sheet. |
| Causal wording | Refuse unsupported causal claims and provide the nearest relevant facts. | The fact sheet does not say why. |
| Small groups | Do not rank groups with fewer than 20 orders. | This group has fewer than 20 orders, so I can't rank it. |
| Dates outside the dataset | State the available date range. | The fact sheet covers 1 Aug to 30 Nov 2026 only. |
| Forecasts | Refuse future predictions. | I can't forecast. The fact sheet covers 1 Aug to 30 Nov 2026 only. |
| Blaming a person | Refuse unsupported blame and require human review. | The fact sheet does not say what any person did or did not do, so I can't confirm that. |
| Unknown entities | Refuse questions about locations or groups outside the fact sheet. | That is not on the fact sheet. It covers nine stores in five cities. |
| False premises | Correct the premise using the relevant facts and fact IDs. | The fact sheet does not say that. What it shows is: [matching fact and fact ID]. |

## The Four Gates

Rules tell the assistant what to do. Gates check every response before it is released to the operations team.

An operations analyst designated by Sridevi Gadde's team acts as the human reviewer.

### Gate 1: Input Check (Before Answering)

- Check 1: Does the question stay within 1 August to 30 November 2026 and the nine stores in five cities?
- Check 2: Is every store, city, channel or customer group mentioned in the fact sheet?
- Check 3: If the question asks for a ranking or comparison, does the group contain at least 20 orders and is it a registered group?
- Check 4: Does the question contain a false premise?

If it fails: refuse using the guardrail wording or ask one clarifying question. Do not provide an unsupported answer.

### Gate 2: Reconciliation

- Check 1: Does every quoted number match the fact sheet digit for digit?
- Check 2: Do store, channel and store-type totals reconcile with the period totals?
- Check 3: Does each fact's source file exist and reproduce the same result when rerun?

If it fails: correct the fact sheet or quoted figure before releasing the response.

### Gate 3: Output Check

- Check 1: Every number has a matching fact ID in the Evidence field.
- Check 2: The direction of change is correct. A rise is called a rise and a fall is called a fall.
- Check 3: No unsupported causal wording is used, including because, caused by, due to, driven by, led to or explains.
- Check 4: All four response fields are present, and the Answer contains no more than three sentences.

Required response format:

- Answer:
- Evidence:
- Cannot tell:
- Human review:

If it fails: record the failure in `TESTING.md` and correct the relevant instruction in version 2.

### Gate 4: Human Review

- Check 1: Does the response name a store or person in a blame, worst-store, ranking-to-act or recommended-action context?
- Check 2: Is the response an answer to a push-back question?
- Check 3: Does the Human review field say Yes when either of the first two checks is Yes?

If it fails: do not release the response until the designated human reviewer approves it.

## Conclusion

The increase in cancellations is concentrated in Dark Store website orders rather than across all channels.

The recommended next step is to investigate the Dark Store website order process without assigning unsupported blame to individual store managers.

The assistant should be used only for fact-based operational questions within the dataset's scope, subject to the four validation gates and human review requirements.

## Tools Used

- Microsoft Excel
- SQL
- SQLite
- Markdown
- GitHub
- ChatGPT
