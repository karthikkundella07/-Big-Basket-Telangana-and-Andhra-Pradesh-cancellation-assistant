# Memo to Sridevi Gadde, Head of Operations

## Decision

Your team may use the assistant to read out the 24 sourced facts on the fact sheet (rates by period, store, channel and order type), but not to explain causes, forecast, or rank or judge a store or a person.

## What the data supports

The cancellation rate rose from 5.9% to 13.6% (up 7.7 points), and the rise sits in dark-store website orders: 47.6% of them were cancelled in Oct-Nov (80 of 168), against 5.7% of all other orders (41 of 719). The same split holds at all four reliable dark stores, including Vijayawada Central, so the data does not support blaming one manager.

## What it cannot tell

1. Why those orders were cancelled: no column records a reason, and cancelled orders have no delivery date, so slow delivery cannot be tested.

2. Anything outside 1 Aug to 30 Nov 2026, or about the two small stores: Guntur Brodipet has 6 orders and Warangal Hanamkonda none, so neither can be ranked.

## Trust and review

The assistant may quote sheet facts with their IDs, refuse forecasts, causes and unknown places, and hold its line when pushed. It may not compute new numbers, rank groups under 20 orders, or blame a person. A named operations analyst, appointed by your team, reviews any reply that names a store or a person in a blame, worst or action context, and any reply to a push-back, before the team uses it.

## Next check

Before any decision about a store or a person, pull the cancellation reasons or order timestamps for the 80 cancelled dark-store website orders and read a sample of them.

---

## Three short answers (outside the 400 words)

1. **Which fact sheet number would you trust least?**

   F21, the mean of website orders per reliable dark store (35.75 in Aug-Sep and 40.50 in Oct-Nov). It averages only four store counts, so an increase at one store can significantly influence the overall mean.

   The reliability threshold is 20 total orders per period, which does not guarantee a large website-order sample at every store. The average also hides differences between individual stores.

   I would verify each store's website order volume, cancellation rate and distribution before concluding that website order volume increased across all reliable dark stores.

2. **What would rules without gates have got wrong in your tests?**

   The original assistant passed 0 of 8 audited replies. It reported a website cancellation rate of 35% instead of 31.3%, ranked Guntur Brodipet despite having only six orders, blamed a manager without evidence and presented the four-month cancellation rate as a full-year figure.

   The Version 1 offline draft passed 16 of 17 prompts. The output validation gate identified Q7's incorrect evidence ID (F32 instead of F47).

   All six selected Version 2 candidate replies passed the draft audit. Separate fresh-chat retesting remains pending.

3. **What would you add to the fact sheet?**

   I would add the following information:

   - Cancellation reasons and cancellation timestamps.
   - Order, dispatch and actual delivery timestamps.
   - Promised delivery times and delivery delays.
   - Product availability and inventory shortages.
   - Payment failures and refund information.
   - Customer exposure to promotional offers.
   - Store staffing levels and dispatch capacity.
   - Website order shares and cancellation rates for individual dark stores.
   - Actual ordering interface, separately from customer sign-up channel.

  
