# Memo to Sridevi Gadde, Head of Operations

## Decision

Recommend a limited factual-query pilot of V2.3 after designated analyst review and your approval: all 17 fresh suite tests passed all four gates, including the eight selected regression prompts. Permit quotes from the 35 sourced facts only, without forecasting, inventing figures, inferring causes or assigning personal blame.

## What the data supports

The cluster rate rose from 5.9% to 13.6% (F01, F02), a 7.7-point increase (F03). In Oct–Nov, Dark Store orders from website sign-ups had a cancellation rate of 47.6%, versus 5.7% for all other orders (F13, F24). The increase is concentrated in that order group, not evidence that one store manager caused it; Vijayawada Central's internal split also supports investigating the shared pattern (F23).

## What it cannot tell

1. The cause of cancellations: no column records cancellation reasons or promised and dispatch timestamps, and cancelled orders have no delivery date (F27).
2. Whether a manager or promotion caused the rise: a rate, a manager name and a customer sign-up channel do not establish actions, offer exposure or responsibility.

## Trust and review

The assistant may quote supported facts with their IDs, clarify dates and respectfully refuse unsupported requests. It may not compute unlisted values, forecast, rank groups under the reliability threshold, or recommend action against a person without review. Coverage is limited to Aug–Nov 2026; sign-up channel is not ordering interface.

A designated operations data analyst from your team must review flagged replies before operational use. Sridevi Gadde is the named decision owner for store or person decisions. Use input check, reconciliation, output check and human review gates. A Human review: Yes flag routes the request, not approves it. V2.0 exposed missing referrals and other gate failures. V2.2 initially passed eight selected tests, but the later 17-prompt rerun exposed three failures. V2.3 corrected the missing evidence and unnecessary review flag and passed all 17 known tests. This is not evidence of universal reliability or actual human approval.

## Next check

Before acting on any store or person, obtain cancellation reasons and order, dispatch, promised-delivery and cancellation timestamps for the cancelled Dark Store website-sign-up orders, and examine a sample across stores (F13).

---

## Three short answers (outside the 400-word memo)

1. **Which fact sheet number would you trust least?**

   F21, mean website orders per reliable Dark Store (35.75 then 40.50). It averages four store counts, so one location can substantially affect the mean. The reliability threshold uses total orders, not website orders; this number alone cannot establish a broad change across individual stores.

2. **What would rules without gates have got wrong in your tests?**

   The V0 audit passed none of eight replies: it misstated the website rate, ranked Guntur despite its sample size, used a four-month rate as an annual figure and blamed a manager. The V1 combined baseline has 13/17 passes (10 supplied original passes and three observed replacement passes). Actual retests progressed from V2.0 1/8, to V2.1 7/8, to the historical selected V2.2 8/8. The later V2.2 full suite passed 14/17; V2.3 passed 17/17, including the selected eight. The revisions enforced exact referrals/refusals, hard-stop clarification, Evidence: None for an unlisted calculation, evidence retention under blame pressure, and appropriate zero-order review routing. Draft candidate passes remain separate from the observed scores.

3. **What would you add to the fact sheet?**

   Cancellation reasons and order, dispatch, promised-delivery and cancellation timestamps. I would also collect sign-up versus ordering-interface fields, promotion exposure, stock availability and payment failure reasons, and compare the reliable Dark Stores individually so the cluster pattern is not mistaken for a cause or personal responsibility.

