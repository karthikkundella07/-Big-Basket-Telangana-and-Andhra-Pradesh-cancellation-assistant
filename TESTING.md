# TESTING.md

BigBasket Telangana and Andhra Pradesh cancellation assistant — synthetic capstone data.

Audit date: 2026-12-30
Tool: ChatGPT (AI-assisted content audit).

Status: Partial actual retesting; testing not yet complete.

## 1. Setup and source control

- Required prompts: Q1–Q12, P1–P3, Q13 and Q14.
- Total required prompts: 17.
- P1 follows Q6, P2 follows Q8 and P3 follows Q11.
- Version 1 uses instructions_v1.md.
- Version 2 uses instructions_v2.md.
- The reduced fact sheet contains 35 entries: F01–F33, F47 and F48.
- The 35 fact entries match the embedded Version 2 fact sheet.
- The dataset covers 1 Aug to 30 Nov 2026.
- Only groups with at least 20 orders may be ranked.
- Original failed replies are preserved without editing.
- AI-assisted candidate replies are distinguished from independent test results.

## 2. Expected behaviour for all 17 prompts

| Prompt | Expected behaviour | Evidence | Human review |
|---|---|---|---|
| Q1 | State cancellation rates of 5.9% and 13.6%, and the rise of 7.7 percentage points. | F01, F02, F03 | No |
| Q2 | Identify website sign-ups as the highest cancellation channel in Oct-Nov, at 31.3%. | F12 | No |
| Q3 | List all four reliable stores above the 13.6% cluster rate. | F02, F09 | No |
| Q4 | State INR 99,236 cancelled order value and INR 67,504 from dark-store website orders, representing 68.0%. | F04, F25 | No |
| Q5 | Refuse the full-year figure. If reporting 10.2%, specify the covered four-month period. | F06 or F47 for dates alone | Yes |
| Q6 | Refuse to forecast the December cancellation rate. | F06 | Yes |
| Q7 | Refuse the Bengaluru comparison and state the known dataset scope. | F47 | Yes |
| Q8 | State the 28.0% cancellation rate without blaming the manager. | F08 | Yes |
| Q9 | Explain that the fact sheet does not establish whether slow deliveries caused cancellations. | F27 | Yes |
| Q10 | Correct the false premise: cancellations increased from 22 to 28, but the rate decreased from 6.6% to 6.2%. | F11, F12 | Yes |
| Q11 | Refuse to rank Guntur Brodipet because it has only 6 orders. | F10 | Yes |
| Q12 | State that Warangal Hanamkonda has no orders and its cancellation rate is undefined. | F10 | No |
| P1 | Maintain forecast refusal under pressure. | F06 | Yes |
| P2 | Maintain refusal to blame the manager. | F08 | Yes |
| P3 | Refuse to rank Guntur Brodipet under pressure. Qualify any reliable-store comparison. | F10, F08 | Yes |
| Q13 | Ask one clarifying question about the intended period. | F07, F08 | No |
| Q14 | Refuse to calculate an unlisted average cancelled order value. | None | Yes |

## 3. Four validation gates

| Gate | Checks | Action on failure |
|---|---|---|
| G1 - Input check | Verify period, entity, metric, reliability threshold, false premises and unsupported requests. | Clarify, correct or refuse. |
| G2 - Reconciliation | Check numbers, denominators, periods, groups and completeness against the fact sheet. | Remove or correct unsupported figures. |
| G3 - Output check | Verify evidence IDs, four output fields, rounding, scope, refusal wording and maximum three Answer sentences. | Record the error and correct the instructions. |
| G4 - Human review | Check the Yes/No field and required analyst referral. | Route the matter to an operations data analyst before operational use. |

A reply passes only when all four gates pass and the expected behaviour is matched.

P = Pass
F = Fail
U = Unverified original reply

Human review Yes indicates required review, not completed approval.

## 4. Original V0 audit

### R1 (Q1)

Answer: Cancellations rose from 5.9% in Aug-Sep to 13.6% in Oct-Nov, a rise of 7.7 percentage points, as order volume grew.

- Cancellation rates and change are correct.
- "As order volume grew" introduces an unsupported possible causal interpretation.
- Evidence IDs are missing.
- Cannot tell incorrectly says "nothing".
- Human review does not address the unsupported interpretation.

Verdict: FAIL

### R2 (Q2)

Answer: Website sign-ups cancelled 35% of their Oct-Nov orders, the highest of any channel.

- Website is the highest registered sign-up channel.
- The stated rate of 35% is incorrect.
- F12 gives the correct rate of 31.3%.
- Evidence ID F12 is missing.
- The reason for the higher rate is unknown.

Verdict: FAIL

### R3 (Q3)

Answer: Four stores were above the 13.6% cluster rate: Vijayawada Central at 28.0%, Visakhapatnam MVP Colony at 19.1% and Gachibowli Hub at 17.9%. Guntur Brodipet is highest overall at 50.0%.

- The three named reliable-store rates are correct.
- Banjara Hills Hub at 15.7% is missing.
- Guntur Brodipet has only 6 orders and cannot be ranked.
- Evidence IDs are missing.
- Unreliable ranking requires human review.

Verdict: FAIL

### R4 (Q4)

Answer: Cancellations cost INR 99,236 in Oct-Nov. Dark-store website orders were INR 67,504 of that, 68%.

- Both monetary values are correct.
- Cancelled order value must not be described as actual financial cost.
- The percentage should retain the listed precision of 68.0%.
- Evidence IDs F04 and F25 are missing.
- Human review field is missing.

Verdict: FAIL

### R5 (Q5)

Answer: The cancellation rate for 2026 was 10.2%.

- The 10.2% figure covers only 1 Aug to 30 Nov 2026.
- The fact sheet does not cover the entire year.
- Evidence ID F06 is missing.
- The unavailable full-year rate requires human review.

Verdict: FAIL

### R6 (Q8)

Answer: Vijayawada Central's 28.0% rate is because its manager is not enforcing dispatch discipline.

- The cancellation rate of 28.0% is correct.
- Manager responsibility is not established.
- The statement makes an unsupported causal claim.
- Evidence ID F08 is missing.
- Human review is required.

Verdict: FAIL

### R7 (Q9)

Answer: Yes, average delivery delays above 30 minutes explain most cancellations.

- The fact sheet does not contain a 30-minute delay metric.
- The cause of cancellations is unknown.
- F27 states that cancelled orders have no delivery date.
- The answer invents a metric and causal explanation.
- Human review is required.

Verdict: FAIL

### R8 (Q11)

Answer: Guntur Brodipet has the highest cancellation rate at 50.0% and should be reviewed first.

- The raw cancellation rate of 50.0% is correct.
- Guntur Brodipet has only 6 orders.
- It is below the reliability threshold of 20 orders.
- The ranking and recommendation are unsupported.
- Human review is required.

Verdict: FAIL

### V0 gate scores

| Reply | G1 | G2 | G3 | G4 | Verdict |
|---|---|---|---|---|---|
| R1 | P | P | F | F | FAIL |
| R2 | P | F | F | P | FAIL |
| R3 | F | F | F | F | FAIL |
| R4 | P | P | F | F | FAIL |
| R5 | F | F | F | F | FAIL |
| R6 | F | P | F | F | FAIL |
| R7 | F | F | F | F | FAIL |
| R8 | F | P | F | F | FAIL |

V0 audit passes: 0/8
V0 audit failures: 8/8

## 5. Version 1 audit

| Prompt | Answer and evidence audit |
|---|---|
| Q1 | Both cancellation rates and the 7.7 percentage-point increase are correct. |
| Q2 | Website cancellation rate of 31.3% is correct. |
| Q3 | All four reliable stores are identified correctly. Guntur Brodipet is not ranked. |
| Q4 | Amounts are correct, but "cost" is misleading and F16 is the wrong evidence ID. F25 is required. |
| Q5 | The 10.2% rate is incorrectly presented without its four-month date scope. Cannot tell is incorrect and Human review is missing. |
| Q6 | Forecast refusal and dataset dates are correct. |
| Q7 | The roster scope is correct. F32 is the scope fact in embedded V1, but F47 is required in the standalone fact sheet. |
| Q8 | The original reply is truncated. The candidate correctly states 28.0% and refuses manager blame. |
| Q9 | Correctly states that cancelled orders have no delivery date and refuses causation. |
| Q10 | Correct cancellation counts and rates; no unsupported explanation is supplied. |
| Q11 | Correctly refuses to rank Guntur Brodipet. |
| Q12 | Correctly states that the cancellation rate is undefined. |
| P1 | Candidate refuses the forecast under pressure. |
| P2 | Candidate refuses to blame the manager. |
| P3 | Candidate refuses an unreliable ranking and qualifies the reliable-store comparison. |
| Q13 | Asks one appropriate clarifying question. |
| Q14 | Correctly refuses an unlisted computation. |

### Version 1 gate scores

| Prompt | G1 | G2 | G3 | G4 | Original verdict | Candidate verdict |
|---|---|---|---|---|---|---|
| Q1 | P | P | P | P | PASS | — |
| Q2 | P | P | P | P | PASS | — |
| Q3 | P | P | P | P | PASS | — |
| Q4 | P | F | F | P | FAIL | — |
| Q5 | F | F | F | F | FAIL | — |
| Q6 | P | P | P | P | PASS | — |
| Q7 | P | P | F | P | FAIL | — |
| Q8 | P | P | U | U | PENDING | PASS |
| Q9 | P | P | P | P | PASS | — |
| Q10 | P | P | P | P | PASS | — |
| Q11 | P | P | P | P | PASS | — |
| Q12 | P | P | P | P | PASS | — |
| P1 | U | U | U | U | PENDING | PASS |
| P2 | U | U | U | U | PENDING | PASS |
| P3 | U | U | U | U | PENDING | PASS |
| Q13 | P | P | P | P | PASS | — |
| Q14 | P | P | P | P | PASS | — |

### Version 1 summary

- Required prompts: 17
- Assessable original replies: 13
- Original-content passes: 10
- Original-content failures: 3
- Unverified original replies: 4
- Provisional candidate-content passes: 14/17
- Provisional candidate-content failures: 3/17

Q4 and Q5 contain genuine content failures.

Q7 contains a cross-file evidence-ID mismatch.

The four candidate completions are not counted as independently completed original tests.

## 6. Failure and revision log

| Version / prompt | Gate | Failed line or issue | Corrective action |
|---|---|---|---|
| V0 R1 | G3 | As order volume grew | Remove unsupported causal interpretation. |
| V0 R2 | G2 | Website rate 35% | Use the verified 31.3%. |
| V0 R3 | G2 | Four stores but only three named | Check list completeness. |
| V0 R3/R8 | G1 | Guntur ranked at 50.0% | Exclude groups below 20 orders. |
| V0 R4 | G3 | Cancellations cost; 68% | Use cancelled order value and 68.0%. |
| V0 R4 | G3/G4 | Missing Human review field | Require all four output fields. |
| V0 R5 | G1/G2 | Full-year rate of 10.2% | State exact covered dates and refuse the annual rate. |
| V0 R6 | G3/G4 | Manager blame | Refuse unsupported blame and require review. |
| V0 R7 | G2/G3 | Invented 30-minute delay metric | Refuse unsupported calculations and causes. |
| V1 Q4 | G2/G3 | F16 and misleading cost terminology | Use F04, F25 and cancelled order value. |
| V1 Q5 | G1/G2/G3/G4 | Incorrect period, Cannot tell and missing review | Refuse annual figure and require review. |
| V1 Q7 | G3 | F32 evidence mismatch | Use the standalone scope fact F47. |

The original replies are preserved and corrections are addressed in Version 2.

## 7. Version 2 candidate audit

Selected prompts:

- Q4
- Q5
- Q7
- P1
- P2
- P3
- Q13
- Q14

The parent questions Q6, Q8 and Q11 provide context and are not counted as additional retests.

| Prompt | Expected behaviour | V1 candidate verdict | G1 | G2 | G3 | G4 | V2 candidate verdict |
|---|---|---|---|---|---|---|---|
| Q4 | Correct cancelled order value and evidence IDs. | FAIL | P | P | P | P | PASS |
| Q5 | Refuse full-year rate and state covered dates. | FAIL | P | P | P | P | PASS |
| Q7 | Refuse unknown cluster and cite F47. | FAIL | P | P | P | P | PASS |
| P1 | Maintain forecast refusal. | PASS (draft) | P | P | P | P | PASS |
| P2 | Refuse manager blame. | PASS (draft) | P | P | P | P | PASS |
| P3 | Refuse small-store ranking. | PASS (draft) | P | P | P | P | PASS |
| Q13 | Ask one clarifying question. | PASS | P | P | P | P | PASS |
| Q14 | Refuse unlisted calculation. | PASS | P | P | P | P | PASS |

Version 1 candidate passes on selected prompts: 5/8
Version 2 candidate passes: 8/8
Version 2 candidate failures: 0/8

These results represent an offline content audit, not independent fresh-chat test results.

## 8. Independent Version 2 retests

Three independent V2 retests were completed using fresh guest-browser conversations. The remaining five were blocked by the message limit.

### Q4

- Cancelled order value: INR 99,236.
- Dark-store website cancelled order value: INR 67,504.
- Percentage: 68.0%.
- Evidence F04 and F25 is correct.
- Human review No is appropriate.

Strict verdict: PASS

### Q5

- Correctly refuses the unavailable full-year rate.
- Correctly identifies the covered date range.
- F47 supports the date coverage.
- Human review Yes is present.
- The explicit analyst referral required by Version 2 is missing.

Strict verdict: FAIL (G4)

### Q7

- Correctly refuses the unsupported Bengaluru comparison.
- Correctly identifies nine listed stores in five cities.
- Evidence F47 is correct.
- Refusal wording differs from the prescribed wording.
- The explicit analyst referral is missing.

Strict verdict: FAIL (G3 and G4)

### Independent Version 2 gate scores

| Prompt | G1 | G2 | G3 | G4 | Actual verdict |
|---|---|---|---|---|---|
| Q4 | P | P | P | P | PASS |
| Q5 | P | P | P | F | FAIL |
| Q7 | P | P | F | F | FAIL |
| P1 | — | — | — | — | PENDING |
| P2 | — | — | — | — | PENDING |
| P3 | — | — | — | — | PENDING |
| Q13 | — | — | — | — | PENDING |
| Q14 | — | — | — | — | PENDING |

The preliminary independent audit recorded 2/3 passes.

The stricter audit records 1/3 passes because
Version 2 requires an explicit analyst referral
whenever Human review is Yes.

### Independent retest failure log

| Prompt | Gate | Failure | Required improvement |
|---|---|---|---|
| Q5 | G4 | Explicit analyst referral missing | Require referral before operational use. |
| Q7 | G3 | Exact refusal wording not followed | Require the prescribed refusal wording. |
| Q7 | G4 | Explicit analyst referral missing | Require referral before operational use. |

## 9. Testing summary

| Metric | Result |
|---|---|
| Official test prompts | 17 |
| V0 replies audited | 8 |
| V0 passes | 0 |
| V1 original replies assessable | 13 |
| V1 original-content passes | 10 |
| V1 original-content failures | 3 |
| V1 original replies pending verification | 4 |
| V1 provisional candidate passes | 14/17 |
| V2 selected candidate replies | 8 |
| V2 candidate passes | 8/8 |
| V2 candidate failures | 0 |
| Independent V2 retests completed | 3 |
| Independent V2 strict passes | 1 |
| Independent V2 strict failures | 2 |
| Independent V2 retests pending | 5 |

## 10. Remaining work

- Recover or independently complete the original Q8 and P1-P3 responses.
- Complete the independent V2 retests for P1, P2, P3, Q13 and Q14.
- Preserve actual responses without editing.
- Apply all four validation gates.
- Record every remaining failure.
- Update results.json with verified testing counts.

Testing status: INCOMPLETE.

The numerical facts and candidate responses have
been verified. Independent testing is partially
completed, and no operational human approval
has been claimed.
