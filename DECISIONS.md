# DECISIONS.md: Assumptions and decisions

## Assumptions

1. **Period:** Period is set by `order_date`. Period 1 is 1 Aug to 30 Sep 2026, and Period 2 is 1 Oct to 30 Nov 2026. All 1,587 clean orders fall within these periods: 700 in Period 1 and 887 in Period 2.

2. **Repeats:** Keep the first row for each repeated `order_id`. All 21 duplicate rows in the uploaded CSV are exact copies; no conflicting repeated IDs were found.

3. **Quarantine:** An `order_value` that is blank, negative or above INR 100,000 goes to quarantine. The actual data contains 13 such rows: 5 negative, 6 blank and 2 above INR 100,000. Order 20932, store 042, Hyderabad, has a value of INR 52,400 and is delivered; it is valid and kept.

4. **City and status spellings:** Map city names by trimming, lower-casing and applying a lookup. `Vizag` is Visakhapatnam, while `Hyd` and `Hyderbad` are Hyderabad. Standardize `Canceled` to `cancelled`.

5. **Reliable group:** Apply the 20-order test to each group within each period. Store 071 has 6 orders and 3 cancellations in Oct-Nov. Store 081 has no orders and is included through the store roster. Neither is eligible for ranking.

6. **Cluster rate:** The Period 2 benchmark is the cancellation rate over all 887 orders: 121 cancellations, or 13.6%. Four reliable stores exceed it: 051 (28.0%), 061 (19.1%), 043 (17.9%) and 041 (15.7%).

7. **Dark-store website order:** `stores.store_type = 'Dark Store'` and `customers.sign_up_channel = 'website'`. An unregistered order has no sign-up channel and is not a website order. Sign-up channel is not the actual ordering interface.

8. **Average delivered spend:** Calculate total delivered spend for each registered customer who has at least one delivered order. The verified average across 365 customers is INR 3,149.15. There are 159 customers strictly above the unrounded average.

9. **Rates of zero orders:** A group with 0 orders has an undefined cancellation rate (NULL), not 0%. A group with orders but no cancellations has a cancellation rate of 0.0%.

10. **Offline testing:** V0 passed 0/8. V1 has 13/17 combined strict baseline passes: 10 of 13 assessable supplied originals and 3 of 4 observed replacements. Four original records were unavailable and MANUAL provenance is unauthenticated. V2.0 had 1/8 actual passes, V2.1 7/8, and the historical selected V2.2 round 8/8 actual strict passes. A fresh V2.2 full-suite run passed 14/17 (7/8 selected subset; three failures). V2.3 passed 17/17 observed strict retests, including 8/8 selected, with zero failures and zero pending. All original and intermediate failed replies remain documented. These are known regression prompts, not a claim of universal reliability or human approval.

11. **The human reviewer:** Sridevi Gadde, Head of Operations, is the named decision owner. An operations data analyst designated by her team is the proposed reviewer for flagged replies before operational use. No reviewer appointment or operational approval has been recorded.

12. **Dates and ratings:** Dates are standardized to YYYY-MM-DD, interpreting slashed dates as DD/MM/YYYY. All 9 invalid ratings are replaced with blanks, not zero.

13. **Rounding:** Rates are rounded to one decimal place and averages to two decimal places. The increase in the cluster rate is 13.6% minus 5.9%, equal to 7.7 percentage points.

14. **Unregistered orders:** Retain orders with missing customer IDs in overall totals. There are 54 such clean orders. They are labelled unregistered, not ranked as a channel, and retained when calculating orders outside dark-store website.

15. **Financial value:** Cancelled order value is not profit loss. Delivered revenue is the sum of delivered order values only.

## Decision 1: The wording of each refusal

- **Chosen:** Each refusal states what the fact sheet covers and cites a relevant fact ID when available.

  - Forecast: "I can't forecast. The fact sheet covers 1 Aug to 30 Nov 2026 only."
  - Unknown location: "That is not on the fact sheet. It covers nine listed stores in five cities in Telangana and Andhra Pradesh."
  - Cause: "The fact sheet does not say why."
  - Unavailable value: "That figure is not on the fact sheet."
  - Ambiguous period: Ask one clarifying question.
  - Small group: Explain that it is not eligible for ranking.

- **Option turned down:** A flat refusal such as "I can't answer that," or inventing an estimate.

- **Why:** Stating the available scope keeps the reader within the evidence and reduces follow-up questions that could lead to guessing.

## Decision 2: When a reply needs human review

- **Chosen:** Review replies requesting personal blame, causal conclusions, forecasts, unsupported figures or entities, unreliable rankings, operational decisions, and push-backs requesting these. Supported factual lookups and clarifying questions need no review.

- **Option turned down:** Review every reply, or review only direct accusations against a person.

- **Why:** Reviewing every factual reply reduces efficiency. Reviewing only blame misses unsupported forecasts, unreliable comparisons and action requests. Human review protects against decisions that could unfairly affect stores or people.

- **Validation:** Apply input check, reconciliation, output check and human review. Preserve the original Q4 and Q5 failures and the Q7 cross-file traceability failure (F32 was the scope fact in the historical V1 configuration, but F47 is the scope fact in the revised standalone sheet). The revised configuration matches the 35 retained facts. Every Human review: Yes reply must explicitly refer the issue to an operations data analyst before operational use. The observed V2.0 and V2.1 failures are retained. V2.2 used a mandatory exact referral sentence, literal refusal, hard-stop clarification, and Evidence: None for unlisted calculations. The fresh V2.2 audit revealed missing evidence in P2 and Q9 and unnecessary review in Q12. V2.3 requires relevant descriptive observations and IDs in causal and blame refusals, preserves them during pressure, and treats supported zero-denominator factual questions as No unless action/ranking or other review triggers are requested. All 17 actual V2.3 retests passed.

## Additional decisions

| Chosen decision | Option turned down | Why |
| --- | --- | --- |
| Keep order 20932 (INR 52,400) | Remove a large but valid value | It is below INR 100,000. |
| Keep unregistered orders | Drop missing customer IDs | Dropping them changes totals and denominators. |
| Use NOT EXISTS | Use unfiltered NOT IN | The subquery contains 54 NULL customer IDs. NOT IN returns 0; NOT EXISTS correctly returns 47 customers who never ordered. |
| Preserve the original V1 responses | Edit failed replies after scoring | Changes must be tested separately in V2. |

## Verification of the supplied data

The uploaded `orders.db(2).csv` contains 1,621 rows and matches the original capstone generator's raw CSV byte for byte. Independent cleaning produced 1,587 clean rows, all matching the regenerated `ops.db` orders table exactly, with zero differences.

| Control | Verified result |
| --- | ---: |
| Raw orders | 1,621 |
| Duplicate records removed | 21 |
| Quarantined records | 13 |
| Clean orders | 1,587 |
| Delivered orders | 1,425 |
| Cancelled orders | 162 |
| Overall cancellation rate | 10.2% |
| Delivered revenue (INR) | 1,249,809 |
| Cancelled order value (INR) | 133,486 |
| Mean order value (INR) | 871.64 |
| Median order value (INR) | 596 |

The raw CSV has store codes and customer IDs, not store names, store types or sign-up channels. The store and customer lookup tables from the unchanged generator provide these fields. The store lookup maps 042 to Ameerpet Mart; the CSV itself identifies 042 in Hyderabad.

Sources: uploaded CSV, unchanged capstone generator, regenerated database, FACTS.md, instructions_v1.md, TESTING.md and transcripts_v2.md. The data controls and all eight replacement SQL files were executed against the database regenerated from the original script. The three historical eight-prompt V2 rounds (1/8, 7/8, 8/8), fresh V2.2 full-suite run (14/17), and final V2.3 full-suite run (17/17, including 8/8 selected) are recorded separately. No human approval has occurred.

