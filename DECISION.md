# DECISIONS.md: Assumptions and decisions

## Assumptions

1. **Period:** Period is set by `order_date`. Period 1 is 1 Aug to 30 Sep 2026 and Period 2 is 1 Oct to 30 Nov 2026. All 1,587 clean orders fall in one of these periods.

2. **Repeats:** Keep the first row for each repeated `order_id`. All 21 duplicate rows are exact copies, so no information is lost.

3. **Quarantine:** An `order_value` that is blank, negative or above INR 100,000 goes to quarantine (13 rows). The INR 52,400 order (order ID 20932, store 042, Hyderabad) is valid and is retained.

4. **City and status spellings:** Standardize by trimming, lower-casing and applying a lookup. `Vizag` is Visakhapatnam; `Hyd` and `Hyderbad` are Hyderabad. Standardize `Canceled` to `cancelled`.

5. **Reliable group:** The 20-order test is applied to each group within each period. A store with fewer than 20 orders is below the line and is not ranked. A store with no orders appears in the output with 0 orders.

6. **Cluster rate:** The Period 2 cancellation rate over all 887 orders is 13.6%. Four reliable stores exceed the cluster rate.

7. **Dark-store website order:** `stores.store_type = 'Dark Store'` and `customers.sign_up_channel = 'website'`. An unregistered order has no sign-up channel, so it is never classified as a website order.

8. **Average delivered spend:** Calculate each registered customer's delivered spend, averaged across the 365 customers who have a delivered order. The average is INR 3,149.15. A total of 159 customers spent strictly above the unrounded average.

9. **Rates of 0 orders:** A store or group with 0 orders has no cancellation rate (NULL), not 0%.

10. **Offline testing:** The 17 Version 1 answers are AI-assisted manual-review drafts. The Version 1 draft passed 16 of 17 prompts. All six selected Version 2 candidate replies passed the draft audit. Separate fresh-chat retesting has not been completed.

11. **The human reviewer:** An operations data analyst appointed by Sridevi Gadde's team reviews flagged replies before operational use.

## Decision 1: The wording of each refusal

- **Chosen:** Each refusal states what the fact sheet does cover and, where possible, cites the relevant fact ID.

  For example:
  "I can't forecast. The fact sheet covers 1 Aug to 30 Nov 2026 only."

  Other refusals:
  - "The fact sheet does not say why."
  - "That figure is not on the fact sheet."
  - "That is not on the fact sheet. It covers nine stores in five cities."

- **Option turned down:** A short, flat refusal such as "I can't answer that," or providing information not supported by the fact sheet.

- **Why:** A flat refusal leaves the reader guessing what to ask next. Saying what the fact sheet covers keeps the reader within the available data, reduces unsupported guesses and prevents misleading answers.

## Decision 2: When a reply needs human review

- **Chosen:** Review is required when a reply involves a store or person in a blame, causal, unreliable-ranking or recommended-action context. Forecasts, unsupported figures, unknown entities and relevant push-back questions also require review.

  Plain factual answers about the cluster, reliable stores, sign-up channels or order types do not require review.

- **Option turned down:** Review every reply, or require review only when a question directly blames a person.

- **Why:** Reviewing every reply would make the assistant slower than necessary, while reviewing only blame could allow unsupported forecasts, misleading comparisons and unreliable rankings.

  The main risk identified in the project is blaming the wrong store or person. Therefore, human review is required for unsupported claims and operational decisions.

  The Version 1 draft passed 16 of 17 prompts. Q7 failed the output validation gate due to an incorrect evidence ID (F32 instead of F47 in the standalone fact sheet).

  Version 2 must use consistent fact IDs, maintain refusal rules and satisfy all four validation gates before operational use.
