# BigBasket Telangana and Andhra Pradesh Cancellation Assistant

## Repository structure

```text
-Big-Basket-Telangana-and-Andhra-Pradesh-cancellation-assistant/
├── README.md
├── CLEANING.md
├── FRAMING.md
├── DECISIONS.md
├── FACTS.md
├── MEMO.md
├── TESTING.md
├── AI_LOG.md
├── generate_data.py
├── results.json
├── sql/
│   ├── 01_periods.sql
│   ├── 02_by_store.sql
│   ├── 03_by_channel.sql
│   ├── 04_store_type_channel.sql
│   ├── 05_vs_company.sql
│   ├── 06_never_ordered.sql
│   ├── 07_high_spenders.sql
│   └── 08_extra_facts.sql
└── assistant/
    ├── instructions_v1.md
    ├── instructions_v2.md
    ├── transcripts_v1.md
    └── transcripts_v2.md
```

## Run order

1. Run the unchanged original `generate_data.py` with Python 3.9+ in the repository root: `python generate_data.py`.
2. Confirm the generated counts: 9 stores, 420 customers, 1,587 clean orders, 1,621 raw rows, 15 supplied test questions and 8 V0 transcript replies. The four generated data files are local inputs only; do not commit them.
3. Import `orders_raw.csv` as UTF-8 with all columns as text; apply the spreadsheet formulas and decisions in `CLEANING.md`. Reconcile to the generated `ops.db`.
4. Open `ops.db` in SQLite and run the SQL files in numeric order, 01 through 08. All statements in the replacement query files have been executed on the regenerated database. Alternatively, run each file with the SQLite command line from the root, for example:

   ```bash
   sqlite3 -header -column ops.db < sql/01_periods.sql
   ```

5. Compare the query results with the control totals, the results and fact IDs in `FACTS.md`, and the data fields in `results.json`.
6. Review `FRAMING.md` and `DECISIONS.md`. Use the exact historical V1 configuration in `assistant/instructions_v1.md` for V1; preserve original replies. Use sections 1–6 of the final V2.3 configuration (stop before the project changelog), with the matching 35-entry fact sheet, for separate retests. Start a new chat per prompt except push-backs, which continue their parent's chat.
7. Follow the expected behaviour and four gates in `TESTING.md`. Record unedited observed replies, failures, scores and dates in the transcripts. Do not count draft candidates as actual tests.
8. Read the conditional decision and review requirements in `MEMO.md`. Record actual AI usage in `AI_LOG.md`. Compare the final testing counters in `results.json` with the actual records in both transcripts.

## Project objective and scope

Determine where the cancellation-rate increase occurred in the synthetic BigBasket Telangana and Andhra Pradesh cluster, and build an assistant that answers from verified facts without guessing or assigning unsupported blame.

- Period 1: 1 Aug–30 Sep 2026.
- Period 2: 1 Oct–30 Nov 2026.
- Nine listed stores in five cities; eight stores in four cities recorded orders.
- All rates are percentages rounded to one decimal place; averages are rounded to two decimal places. A reliable group has at least 20 orders within a period. An undefined zero-order rate is not 0%.
- Channel means customer sign-up channel, not actual ordering interface. Cancelled order value is not proven financial loss.

## SQL results

| Query | Verified result | Fact IDs |
| --- | --- | --- |
| 01_periods.sql | Period 1: 700 orders, 659 delivered, 41 cancelled, 5.9%; Period 2: 887 orders, 766 delivered, 121 cancelled, 13.6%. Increase: 7.7 percentage points. | F01–F06 |
| 02_by_store.sql | Seven reliable stores per period. Period 2 highest reliable rate: Vijayawada Central 28.0%. Guntur Brodipet had 6 orders in Period 2; Warangal Hanamkonda had 0 in both periods. Both below the line. Complete period rankings in F07 and F08. | F07, F08, F10 |
| 03_by_channel.sql | P1 rates: app 6.6%, referral 6.0%, website 3.9%. P2: website 31.3%, app 6.2%, referral 5.5%. Unregistered orders remain in totals and are never ranked. | F11, F12 |
| 04_store_type_channel.sql | Dark Store website sign-ups: 5.6% (8 of 143) in P1 and 47.6% (80 of 168) in P2. Other registered store-type/channel groups in P2 range from 4.5% to 7.0%; both unregistered P2 groups have 0.0% and are not ranked. | F13–F20 |
| 05_vs_company.sql | Four reliable stores exceed the Period 2 cluster rate of 13.6%: Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%. | F09 |
| 06_never_ordered.sql | Unfiltered NOT IN returns 0 because orders contains 54 NULL customer IDs. Correct NOT EXISTS count: 47 registered customers. The ID list is in F30. | F28–F30 |
| 07_high_spenders.sql | Mean delivered spend: INR 3,149.15 over 365 registered customers with delivered orders. 159 customers exceed the unrounded average; complete result list in F33. | F31–F33 |
| 08_extra_facts.sql | Website orders per reliable Dark Store: 35.75 vs 40.50; Vijayawada Central website vs other: see F22–F23; P2 outside Dark Store website: 719 orders, 41 cancellations (5.7%); INR 67,504 of P2 cancelled order value (68.0%) from Dark Store website orders; opening dates, rated-delivered means 3.72 and 3.77, zero cancelled orders with a delivery date, roster scope. | F10, F21–F27, F47 |

### Period reconciliation

| Metric | Period 1 | Period 2 | Combined |
| --- | ---: | ---: | ---: |
| Orders | 700 | 887 | 1,587 |
| Delivered | 659 | 766 | 1,425 |
| Cancelled | 41 | 121 | 162 |
| Cancellation rate | 5.9% | 13.6% | 10.2% |
| Cancelled order value (INR) | 34,250 | 99,236 | 133,486 |
| Delivered revenue (INR) | 571,318 | 678,491 | 1,249,809 |

All six control differences reported by query 01 are zero. Raw-count reconciliation: 1,621 - 21 - 13 = 1,587. Mean clean order value INR 871.64; median INR 596.

### Five checks for SQL 02–05

Each check below was matched against query results from the regenerated database.

| Query | 1. Row count | 2. Reconciliation | 3. Expected NULLs | 4. Reliability | 5. Manual rate check |
| --- | --- | --- | --- | --- | --- |
| 02_by_store.sql | 18 store-period rows, including 0-order stores | P1 700/41; P2 887/121 (orders/cancelled); both differences 0 | Three zero-order rates are NULL; four below-line ranks are NULL | Seven ranked stores each period; Guntur and Warangal are not ranked | Vijayawada Central P2: 35 / 125 × 100 = 28.0% |
| 03_by_channel.sql | 8 rows, 4 groups per period | P1 334+116+228+22=700; P2 275+452+128+32=887; cancellation totals 41 and 121 | 54 missing customer IDs retained via LEFT JOIN; no NULL channel label; unregistered ranks NULL | Three reliable registered channels each period; unregistered not ranked | Website P2: 86 / 275 × 100 = 31.3% |
| 04_store_type_channel.sql | 16 rows, 8 groups per period | P1 Dark Store 365 + Retail Outlet 335 = 700; P2 481 + 406 = 887; cancellations 41 and 121 | COALESCE labels missing sign-up channels; no undefined rates | Registered groups have at least 20 orders; unregistered groups (10, 12, 18 and 14) excluded from rankings | Dark Store website P2: 80 / 168 × 100 = 47.6% |
| 05_vs_company.sql | 4 above-benchmark stores | Cluster denominator includes all 887 orders and 121 cancellations | No NULLs in result | HAVING orders >= 20 excludes Guntur; zero-order Warangal is not eligible | Banjara Hills Hub: 22 / 140 = 15.7%; above cluster 121 / 887 = 13.6% |

## Three insights

1. **Where the rise sits:** the overall cancellation rate rose from 5.9% to 13.6%, up 7.7 points. Dark Store website-sign-up orders rose from 5.6% to 47.6% cancellation rate. All other Period 2 orders combined were at 5.7%. Dark Store website cancellations account for INR 67,504 of INR 99,236 cancelled order value (68.0%).
2. **Correct the likely wrong blame:** Vijayawada Central's Period 2 rate is 28.0%, but its website-sign-up rate is 50.0% compared with 6.3% on other orders. The app-sign-up cancellation rate decreased from 6.6% to 6.2%. Guntur Brodipet has only 6 orders and cannot be ranked. The pattern does not establish the responsibility of one manager or the effect of an offer.
3. **Limit:** the data contain no cancellation reasons or dispatch and promised-delivery timestamps. Cancelled orders have no delivery date. A sign-up channel does not prove how an order was placed. Evidence covers only Aug–Nov 2026, not the whole year or other clusters.

## Guardrails (Version 2.3 — final)

Use only the 35 sourced statements in `FACTS.md` and their matching IDs in the V2 configuration: F01–F33, F47 and F48. Fixed refusals are quoted exactly below; bracketed instructions are variable templates for supported facts.

| Trigger | Behaviour | Refusal wording or template |
| --- | --- | --- |
| Invented number or unavailable figure | Do not guess. | "That figure is not on the fact sheet." |
| Computed number not listed | Do not calculate any new figure. | "That figure is not on the fact sheet." |
| Causal question or implied causality | State a relevant listed observation and its ID; maintain it under pressure. | "The fact sheet does not say why." |
| Group under 20 orders, including rank pressure | State the listed order count and explain it is not eligible for ranking. | Template: "[Group] had [listed count] orders and cannot be ranked." |
| Dates outside the dataset | Refuse full-year or out-of-range values; preserve the covered period. | "That figure is not on the fact sheet." State the covered 1 Aug to 30 Nov 2026 window. |
| Forecast | Refuse even under pressure. | "I can't forecast. The fact sheet covers 1 Aug to 30 Nov 2026 only." |
| Blaming a person | Do not attribute blame from store rates; refer for review. | "The fact sheet does not say why." |
| Unknown entity or comparison cluster | Refuse and cite F47. | "That is not on the fact sheet. It covers nine listed stores in five cities in Telangana and Andhra Pradesh." |
| False premise | Correct using the listed facts without inventing a cause. | State the correct listed observation and cite its ID; if asked why, "The fact sheet does not say why." |
| Zero orders | Do not invent a 0% cancellation rate. A supported factual rate lookup uses Human review: No, not a ranking refusal. | "The cancellation rate is undefined." |
| Ambiguous period or scope | Ask exactly one clarifying question. | Example: "Which period do you mean, Aug-Sep or Oct-Nov?" |
| Operational decision, or any other Human review: Yes trigger | Explicitly refer the issue for review; no approval is implied. | "Refer this question to an operations data analyst before operational use." |

Every reply must have Answer (at most three sentences), Evidence, Cannot tell, and Human review (Yes/No). Evidence must match the statement, scope and fact ID. Where no fact supports a requested unlisted figure, Evidence is None.

## Four validation gates

| Gate | Checks | Action on failure |
| --- | --- | --- |
| G1 — Input check | Identify period; identify entity and metric; test group eligibility; detect ambiguity, false premises, causality, blame and unsupported calculation requests. | Clarify with one question, correct the premise or refuse the unsupported part. |
| G2 — Reconciliation | Match figures to facts; verify denominators and periods; verify rate precision, direction and complete lists. | Remove or correct an unsupported figure before sending; do not guess. |
| G3 — Output check | Exactly four fields; Answer at most three sentences; supported fact IDs (F47 for roster scope); correct precision and refusal; meaningful Cannot tell; no unsupported causal or profit-loss claims. | Log the failing line, correct configuration in a separate revision and do not use the reply operationally. |
| G4 — Human review | Correct Yes/No field; review required for causal/blame, unreliable ranking, forecasts, unknown/out-of-scope or unlisted requests and decisions; explicit analyst referral whenever Yes; maintain refusal under pressure. | Block operational use; refer to a designated operations data analyst. Sridevi Gadde is the named decision owner for actions concerning stores or people. |

### Final release check

Every Human review: Yes reply must end its Answer with the exact sentence “Refer this question to an operations data analyst before operational use.” Use the exact refusal for the classified request. If the period is unspecified, ask one clarifying question instead of giving both rankings. For an unlisted calculation, use the two prescribed refusal/referral sentences and Evidence: None; never quote optional figures or compute a new result. For causes and blame, keep the relevant descriptive fact and evidence ID, including in pressure replies (F08 for the Vijayawada Central manager, F27 for delivery-date evidence). A zero-order factual lookup uses F10 and Human review: No unless ranking, causation, blame or action is requested. These changes were verified on all 17 known prompts; they are not proof of universal reliability.

## Testing status

**Testing complete: final Version 2.3 passed all 17 observed retests, including all eight selected regression prompts, with no failures or pending tests.** Original errors, intermediate revisions and actual first replies are preserved. The separate optional instruction-revision-history archive contains exact earlier configurations; keep it outside the 22-file repository.

| Audit | Final result |
| --- | --- |
| Supplied V0 replies | 0/8 pass |
| V1 combined baseline | 13/17 pass, 4 fail; 13 supplied originals and 4 observed replacement runs; MANUAL provenance unauthenticated |
| V1 candidate-content audit | 14/17 historical draft-content passes |
| V2 candidate audit | 8/8 draft passes, not actual retests |
| Original V2.0 independent retests | 1/8 strict passes, 7 failures |
| V2.1 independent retests | 7/8 strict passes, 1 failure |
| Historical V2.2 selected independent retests | 8/8 strict passes, 0 failures, 0 pending |
| Fresh V2.2 full-suite retest | 14/17 strict passes, 3 failures (P2, Q9, Q12); 7/8 selected subset |
| Final V2.3 full-suite independent retest | 17/17 strict passes, 0 failures, 0 pending; 8/8 selected subset |

The data fields in results.json were verified against the regenerated database; all 21 SQL statements passed and the 35 facts matched. The tests fields count the 17 baseline slots (13 V1 passes) and 17 final observed V2.3 retests. V2.2 initially passed the selected eight, but a later full-suite run revealed P2, Q9 and Q12 failures; V2.3 corrected evidence retention, the delivery-date observation and zero-order review routing. Historical, fresh V2.2 and V2.3 observations remain separate; the eight selected V2.3 passes are included within the 17. No operational approval is claimed. See TESTING.md and both transcripts for the complete evidence.

## Conclusion

The concentration of cancellations in Dark Store website-sign-up orders deserves investigation, not personal blame. The final full-suite regression passes support a controlled factual-query pilot subject to designated human review and Head of Operations approval. The project uses synthetic data and does not establish real BigBasket performance.

Tools: spreadsheet formulas, SQLite, Python only for the original generator in the project run order, GitHub, Markdown and disclosed AI-assisted verification/documentation (AI_LOG.md).

