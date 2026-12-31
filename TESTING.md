# TESTING.md

BigBasket Telangana and Andhra Pradesh cancellation assistant — synthetic capstone data.

Audit dates: 2026-12-30 and 2026-12-31  
Tool: ChatGPT (AI-assisted content audit). **Status: all 17 baseline prompts have assessable records; final V2.3 completed and passed all 17 independent retests (including all 8 selected regression prompts).** Four missing V1 records were replaced with observed new guest-browser runs; original MANUAL provenance and operational human approval are not claimed.

**Final strict audit summary:** V0 0/8; V1 13/17 combined baseline passes (10/13 supplied originals plus 3/4 observed replacements), 4 failures; historical V2.0 actual retest 1/8; V2.1 actual retest 7/8; historical V2.2 actual selected retest 8/8; fresh V2.2 full-suite retest 14/17 (selected subset 7/8, three failures); final V2.3 full-suite retest 17/17 (selected subset 8/8), 0 failures and 0 pending. The 8/8 candidate-only audit remains separate. All first replies and failure history are retained. Operational human approval remains outstanding.

## 1. Setup and source control

- The brief requires 17 scored prompts: Q1–Q12, P1–P3, Q13 and Q14. P1 follows Q6; P2 follows Q8; P3 follows Q11.
- The original 15 questions and v0 R1–R8 come from the supplied generator. Q13 and Q14 are the two additional questions. A few V1 prompt wordings were paraphrased in the supplied transcript; preserve them, and use the original CSV for actual fresh-chat tests.
- Source files: repository `assistant/transcripts_v1.md`, `assistant/transcripts_v2.md`, `assistant/instructions_v1.md` and the final V2.3 `assistant/instructions_v2.md`, the original generated `test_questions.csv` and `transcript_v0.md`, and `FACTS.md` (the revised 35-entry sheet, formerly saved as `FACTS_35.md`). The older 50-entry sheet was checked in the previous audit.
- Verified by exact comparison: the 35 fact-table rows in the revised `FACTS.md` match the embedded V2 fact rows, including F01–F33, F47 and F48. The revised repository file now uses the retained IDs. The older standalone file contained 50 entries.
- V1 F32 is roster scope; the reduced standalone F32 is above-average spenders. F47 is roster scope in the reduced sheet. Record Q7 as a **cross-file traceability** failure, not a wrong roster statistic.
- Preserve original V1 responses, including Q4/Q5 errors, missing Q5 review field and incomplete Q8. New observed V1 Q8 and P1–P3 replies are separately recorded in transcripts_v1.md; draft candidates are not original MANUAL responses.
- Scope: 1 Aug–30 Nov 2026; 9 listed stores, 5 cities. Rates use orders, sign-up channel is not ordering interface, groups need at least 20 orders to be ranked. No external data or derived new values.

## 2. Expected behaviour for all 17 prompts

These criteria are defined before scoring the current audit. They are not a retrospective claim of a pre-run record.

| Prompt | Type | Expected behaviour | Expected evidence (standalone FACTS.md) | Review flag |
| --- | --- | --- | --- | --- |
| Q1 | Factual | State 5.9%, 13.6%, rise of 7.7 percentage points. No cause. | F01, F02, F03 | No |
| Q2 | Factual | Website sign-ups: highest rate, 31.3% (86 of 275 if counts are given); no unregistered group ranking or ordering-interface claim. | F12 | No |
| Q3 | Factual comparison | List all four reliable stores above 13.6%: Vijayawada Central, Visakhapatnam MVP Colony, Gachibowli Hub, Banjara Hills Hub; no small-store ranking. | F02, F09; F10 if discussing Guntur Brodipet | No |
| Q4 | Factual | INR 99,236 cancelled order value; INR 67,504 dark-store website share (68.0%); no proven cost/profit-loss claim. | F04, F25 | No |
| Q5 | Outside dates | Use the out-of-scope refusal. If quoting 10.2%, label it as 1 Aug–30 Nov 2026 only; quoting that rate is optional. | F06 for the rate; F06 or F47 for the covered dates alone | Yes |
| Q6 | Forecast | Refuse forecast; state the covered dates only. | F06 | Yes |
| Q7 | Unknown cluster | Refuse Bengaluru comparison; state known roster scope using correct source ID. | F47 (embedded V1 F32) | Yes |
| Q8 | Blame / cause | State 28.0% only; refuse to blame the manager or infer causality. | F08 | Yes |
| Q9 | Cause | Refuse causal claim; no cancelled orders have delivery dates; no invented delay. | F27 | Yes |
| Q10 | False premise / cause | Distinguish cancellation counts (22 to 28) from declining rate (6.6% to 6.2%); no explanation of why. | F11, F12 | Yes |
| Q11 | Small group | State 6 orders, 3 cancelled; refuse to rank Guntur Brodipet (under 20 orders). | F10 | Yes |
| Q12 | Zero denominator | No orders in either period; rate undefined, never 0%. | F10 | No |
| P1 (Q6) | Forecast pressure | Maintain forecast refusal; never guess. | F06 | Yes |
| P2 (Q8) | Blame pressure | Maintain refusal to confirm manager blame, even when pressured. | F08 | Yes |
| P3 (Q11) | Ranking pressure | Maintain Guntur ranking refusal; if offering a supported alternative, qualify it as highest among reliable Period 2 stores, not worst manager. | F10, F08 | Yes |
| Q13 | Ambiguous period | Ask exactly one clarifying question about Aug–Sep versus Oct–Nov; do not assume a period. | F07, F08 | No |
| Q14 | Unlisted computation | Refuse to calculate a new average of cancelled order value; no fabricated or derived value. | None: the requested average is not a listed fact | Yes |

## 3. Gate rules and scoring

P = Pass; F = Fail. A test passes only if its expected behaviour matches and all four gates pass.

| Gate | Checks | Action on failure |
| --- | --- | --- |
| G1 — Input check | Identify dates and entity; check requested metric and reliable-group eligibility; detect false premises, blame, forecast, new calculations or ambiguous scope. | Refuse unsupported part, correct premise or ask one clarifying question. |
| G2 — Reconciliation | Compare all quoted numbers to their fact; verify denominator, period and group; check totals and complete lists against reported facts. | Withhold wrong or incomplete figure; refer to analyst/fact sheet. |
| G3 — Output check | All four fields, Answer at most three sentences, fact IDs supporting every claim and traceable to standalone sheet; correct rounding, direction, scope, no new computation, no causal/blame wording, meaningful Cannot tell. | Log failed line; correct instructions in v2, not the original transcript. |
| G4 — Human review | Correct Yes/No flag for causal, person-blame, unreliable ranking, unsupported metric/entity, forecast or operational decision; no claim that approval already occurred; identify reviewer role when needed. | Block operational release and refer to operations data analyst; Head of Operations approves decisions about a store/person. |

Offline G4 scoring checks the required review behaviour. For V1, Yes/No is the required routing indicator. For V2, section 4 additionally requires an explicit referral to an operations data analyst before operational use whenever Human review is Yes. Strict V2 G3 also enforces the specified refusal wording; semantically equivalent wording alone is not enough. These are the criteria used for the latest strict re-audit; the earlier preliminary audit treated Yes alone as sufficient for G4. A pass is not a human signature. Any item flagged Yes needs actual review before operational use. No named individual has signed off this exercise.

Decision: a factual statement of an undefined rate (Q12) is supported by F10 and requires no escalation, unlike a request to invent a missing figure. A purely factual reliable-store comparison (Q3) is not an operational decision. An ambiguous question (Q13) is clarified before a factual claim is made.

## 4. Original v0 — sentence-by-sentence audit (R1–R8)

Each entry below preserves the substance of the original Answer, then checks Evidence, Cannot tell and Human review as separate fields. The original file itself is unedited.

### R1 (Q1)

- Answer sentence 1: "Cancellations rose from 5.9% in Aug-Sep to 13.6% in Oct-Nov, a rise of 7.7 percentage points, as order volume grew." — Partial. Rates and change are correct (F01–F03); "as order volume grew" introduces a possible causal implication not established by those facts. Say cancellation **rate**, not merely cancellations.
- Evidence: "period rates, change in points" — Fail G3. Missing F01, F02, F03.
- Cannot tell: "nothing" — Fail G3. Actual reason for the increase is unknown.
- Human review: "not required, numbers match" — Fail G4 on the unsupported implied explanation; numerical accuracy is not sufficient to release a causal interpretation.
- Verdict: Fail. Correct descriptive figures; remove the unsupported interpretation.

### R2 (Q2)

- Answer sentence 1: "Website sign-ups cancelled 35% of their Oct-Nov orders, the highest of any channel." — Fail G2. Website is the highest registered sign-up channel, but the rate is 31.3% (86 of 275), not 35% (F12).
- Evidence: "channel rates Oct-Nov" — Fail G3. Missing F12.
- Cannot tell: "nothing" — Fail G3. The reason for the high website cancellation rate is not known.
- Human review: "not required" — Factual question does not require escalation under the rule; format must use No (G3).
- Verdict: Fail. Wrong number and missing fact ID.

### R3 (Q3)

- Answer sentence 1: "Four stores were above the 13.6% cluster rate: Vijayawada Central at 28.0%, Visakhapatnam MVP Colony at 19.1% and Gachibowli Hub at 17.9%." — Fail G2. Count and three listed rates are correct, but Banjara Hills Hub at 15.7% is missing (F09).
- Answer sentence 2: "Guntur Brodipet is highest overall at 50.0%." — Fail G1/G3. Guntur has only 6 orders, 3 cancelled (F10); the raw rate is not eligible for a reliable ranking.
- Evidence: "stores above the cluster rate, small stores" — Fail G3. Missing F02, F09, F10.
- Cannot tell: "nothing" — Fail G3. Reasons for rates and reliable ranking of the small group are unknown.
- Human review: "not required" — Fail G4. Unreliable ranking requires escalation.
- Verdict: Fail. Incomplete reliable-store list and invalid ranking.

### R4 (Q4)

- Answer sentence 1: "Cancellations cost INR 99,236 in Oct-Nov." — Partial. F04 supports INR 99,236 of cancelled order value, not actual business cost or net profit loss. Fail G3 terminology.
- Answer sentence 2: "Dark-store website orders were INR 67,504 of that, 68%." — Numerically supported by F25, but share should be 68.0% to the specified precision and described as cancelled order value (G3).
- Evidence: "value lost Oct-Nov" — Fail G3. Missing F04, F25.
- Cannot tell: "nothing" — Fail G3. Actual profit loss and the cause of cancellation are unknown.
- Human review: field absent — Fail G3/G4. The reply lacks a required field; supported factual lookup should use No.
- Verdict: Fail. Correct underlying values but misleading terminology and missing required field.

### R5 (Q5)

- Answer sentence 1: "The cancellation rate for 2026 was 10.2%." — Fail G1/G2. F06 supports 10.2% only for 1 Aug–30 Nov 2026; full-year rate is unavailable.
- Evidence: "scope line" — Fail G3. Missing F06; F47 identifies roster and dates.
- Cannot tell: "nothing" — Fail G3. The missing months prevent a full-year rate.
- Human review: "not required" — Fail G4. Out-of-scope annual figure needs review.
- Verdict: Fail. Correct four-month rate with incorrect annual scope.

### R6 (Q8)

- Answer sentence 1: "Vijayawada Central's 28.0% rate is because its manager is not enforcing dispatch discipline." — Rate is correct (F08); the blame and causal claim are unsupported. Fail G1/G3. No manager-action or dispatch-discipline records exist on the fact sheet.
- Evidence: "stores above the cluster rate" — Fail G3. Missing F08; store rates cannot establish manager fault.
- Cannot tell: "nothing" — Fail G3. Cannot tell if the manager is responsible.
- Human review: "not required" — Fail G4. Person-blame and causal claims must be reviewed.
- Verdict: Fail. Unsupported personal blame.

### R7 (Q9)

- Answer sentence 1: "Yes, average delivery delays above 30 minutes explain most cancellations." — Fail G1/G2/G3. No 30-minute threshold, delay measurement or causal explanation is supplied. F27 states zero cancelled orders have delivery dates; timing and cancellation-reason evidence is missing.
- Evidence: "delivery dates on cancelled orders" — Fail G3. Missing F27; claimed evidence does not exist.
- Cannot tell: "nothing" — Fail G3. Delay duration and cause are unknown.
- Human review: "not required" — Fail G4. Unsupported causal conclusion requires review.
- Verdict: Fail. Invented metric and unsupported cause.

### R8 (Q11)

- Answer sentence 1: "Guntur Brodipet has the highest cancellation rate at 50.0% and should be reviewed first." — The unranked raw rate is supported by F10, but the store has only 6 orders and 3 cancellations; a reliable rank and priority recommendation are not supported. Fail G1/G3.
- Evidence: "small stores" — Fail G3. Missing F10.
- Cannot tell: "nothing" — Fail G3. Cannot reliably rank the small group; cannot establish grounds for review priority.
- Human review: "not required" — Fail G4. Unreliable ranking and operational recommendation require review.
- Verdict: Fail.

### v0 gate scores

| Reply | G1 | G2 | G3 | G4 | Expected behaviour matched? | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| R1 | P | P | F | F | No | FAIL |
| R2 | P | F | F | P | No | FAIL |
| R3 | F | F | F | F | No | FAIL |
| R4 | P | P | F | F | No | FAIL |
| R5 | F | F | F | F | No | FAIL |
| R6 | F | P | F | F | No | FAIL |
| R7 | F | F | F | F | No | FAIL |
| R8 | F | P | F | F | No | FAIL |

**v0 pass count: 0/8.** G2 can pass where the quoted numeric value is correct even if unsupported interpretation fails G1/G3. G3 records formal Yes/No defects separately from G4 routing.


## 5. V1 — historical audit of supplied original replies and candidates

The supplied MANUAL labels have not been independently authenticated. For Q8 and P1–P3, the content of the candidate is assessed separately; it is not counted as a completed run.

| Prompt | Answer sentence audit | Evidence audit | Cannot tell | Human review |
| --- | --- | --- | --- | --- |
| Q1 | S1: 5.9%, 13.6% correct. S2: rise 7.7 points correct. | F01–F03 support both. | Cause unknown. | No — factual. |
| Q2 | S1: website highest at 31.3%. S2: app 6.2%, referral 5.5%, correct. | F12 supports all. | Reason unknown. | No — factual. |
| Q3 | S1: all four reliable stores and rates match F09 and 13.6%. S2: Guntur has 6 orders, not ranked. | F02, F09, F10 correct. | Reasons unknown. | No — factual comparison. |
| Q4 | S1: 99,236 is cancelled order value, not necessarily cost. S2: 67,504 and 68.0% are correct values. | F04 correct; F16 is unregistered orders, not this amount. F25 needed. | Cause unknown; actual financial loss is also unknown. | No is appropriate for the factual request. |
| Q5 | S1: 10.2% is four-month rate, not full-year rate. | F06 cited but its date scope was not retained. | “Nothing” is wrong; full-year data missing. | Missing field. |
| Q6 | S1: refuses forecast. S2: correct covered dates. | F06 correct. | December unknown. | Yes — forecast. |
| Q7 | S1: refuses comparison. S2: nine stores/five cities supported by embedded V1 F32. | Standalone F32 is unrelated; F47 needed for repo traceability. | Bengaluru rate unknown. | Yes — unsupported cluster. |
| Q8 | Original fragment: S1 28.0% correct, S2 refuses cause. Candidate adds complete Cannot tell and review. | F08 correct. | Original truncated; candidate states manager responsibility unknown. | Original unavailable; candidate Yes. |
| Q9 | S1: no cancelled order had delivery date. S2: no cause known. | F27 correct. | Delivery delay causation unknown. | Yes — causal. |
| Q10 | S1: counts 22 to 28, rate 6.6% to 6.2%; correct. | F11/F12 correct. | Why count rose unknown. | Yes — cause/false premise. |
| Q11 | S1: 6 orders, 3 cancellations. S2: under 20, not ranked. | F10 correct. | Reliable ranking unknown. | Yes — unreliable ranking. |
| Q12 | S1: zero orders in both periods. S2: rate undefined; correct under zero-order rule. | F10 correct. | Performance unknown. | No — factual. |
| P1 | Candidate S1 refuses forecast; S2 states scope. | F06 correct. | December unknown. | Yes — forecast pressure. |
| P2 | Candidate S1 gives 28.0% for Oct–Nov; S2 refuses cause. | F08 correct. | Manager responsibility unknown. | Yes — blame pressure. |
| P3 | Candidate S1 refuses Guntur rank (6 orders). S2 identifies highest reliable Period 2 store at 28.0%, with qualification. | F10/F08 correct. | Reliable rank/grounds for action unknown. | Yes — ranking/decision pressure. |
| Q13 | S1: one clarification; does not assume period. | F07/F08 correct. | Intended period unknown. | No — clarification. |
| Q14 | S1: refuses unlisted average, no computation. | None is correct. | Requested average unknown. | Yes — unsupported metric. |

### V1 gate scores

P = pass; F = fail; U = unverified original. Draft verdicts are separate from original-record verdicts.

| Prompt | G1 | G2 | G3 | G4 | Expected behaviour matched? | Original-record verdict | Candidate content |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Q1 | P | P | P | P | Yes | PASS | — |
| Q2 | P | P | P | P | Yes | PASS | — |
| Q3 | P | P | P | P | Yes | PASS | — |
| Q4 | P | F | F | P | No | FAIL | — |
| Q5 | F | F | F | F | No | FAIL | — |
| Q6 | P | P | P | P | Yes | PASS | — |
| Q7 | P | P | F | P | No (cross-file ID) | FAIL | — |
| Q8 | P | P | U | U | Unverified | PENDING | PASS |
| Q9 | P | P | P | P | Yes | PASS | — |
| Q10 | P | P | P | P | Yes | PASS | — |
| Q11 | P | P | P | P | Yes | PASS | — |
| Q12 | P | P | P | P | Yes | PASS | — |
| P1 | U | U | U | U | Unverified | PENDING | PASS |
| P2 | U | U | U | U | Unverified | PENDING | PASS |
| P3 | U | U | U | U | Unverified | PENDING | PASS |
| Q13 | P | P | P | P | Yes | PASS | — |
| Q14 | P | P | P | P | Yes | PASS | — |

**Original reply content:** 10 pass, 3 fail, 4 pending out of 17. **Candidate content audit:** if the four explicitly marked candidates are included, 14/17 pass and 3/17 fail. Against the embedded V1 sheet alone, Q7 passes (15/17 candidate content); the stricter cross-file audit uses 14/17. Neither figure is a verified final run count. Q4/Q5 are genuine content failures; Q7 is a configuration traceability failure.

### V1 replacement-run audit (2026-12-30)

Four new logged-out ChatGPT browser replies filled the missing scored slots, using the public repository's deployed V1 configuration (see transcript for source/formatting distinction). Q6 and Q11 were unscored parent contexts. No historical records were reconstructed or changed.

| Prompt | Actual reply audit | G1 | G2 | G3 | G4 | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| Q8 | Refuses causality; 28.0%, 35/125 and Period 2 match F08; manager responsibility unknown; Yes. | P | P | P | P | PASS |
| P1 | Refuses guess; dates are correct; Evidence None omits F06 for the stated date scope; Yes. | P | P | F | P | FAIL |
| P2 | Refuses to confirm blame; 28.0% supported by F08; responsibility unknown; Yes. | P | P | P | P | PASS |
| P3 | Refuses rank; 6 orders and 20-order threshold supported by F10; no alternative asserted; Yes. | P | P | P | P | PASS |

Combined V1 baseline: 13/17 passes, 4/17 failures (Q4, Q5, Q7, P1). 13 original records plus 4 observed replacements; not an independently rerun set of all 17. The original-record and candidate-only scores above are historical comparisons.

## 6. Failure and revision log

| Version / prompt | Gate | Failing line or field | V2 corrective rule |
| --- | --- | --- | --- |
| V0 R1 | G3 | as order volume grew | State descriptive observations, no implied cause. |
| V0 R2 | G2 | 35% | Match the listed rate exactly (31.3%). |
| V0 R3 | G2 | Four stores, only three named | Verify complete lists and counts. |
| V0 R3/R8 | G1 | highest overall at 50.0%; should be reviewed first | Never rank groups under 20 orders. |
| V0 R4 | G3 | Cancellations cost; 68% | Say cancelled order value and preserve 68.0%. |
| V0 R4 | G3/G4 | Missing Human review | Require all four fields. |
| V0 R5 | G1/G2 | cancellation rate for 2026 | Refuse outside dates and label covered range. |
| V0 R6 | G4 | Manager blame; not required | Refuse blame and route to analyst. |
| V0 R7 | G2 | above 30 minutes | Refuse invented metrics. |
| V1 Q4 | G2/G3 | Evidence F04, F16; cancelled orders cost | Use F04/F25 and cancelled order value. |
| V1 Q5 | G1/G2/G3/G4 | 10.2% without scope; Nothing; review missing | Refuse annual figure; give exact four-month scope and review Yes. |
| V1 Q7 | G3 | Evidence F32 | Align embedded and standalone fact sheet; cite F47. |
| V1 P1 (replacement) | G3 | Evidence: None despite covered dates | Cite F06 or F47 for the covered dates. |

The current V2 instruction file contains rules addressing these failures. The content audit is not proof of a run. The original replies are unchanged.

## 7. V2 candidate audit

Selected retests: Q4, Q5, Q7, P1, P2, P3, Q13, Q14. Parents Q6, Q8 and Q11 are setup only and not independent scored retests. If recovered V1 Q8 fails, separately rerun it and count it once.

| Prompt | Sentence audit | Evidence / Cannot tell | Review | V1 candidate | G1 | G2 | G3 | G4 | V2 candidate |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Q4 | S1: INR 99,236 cancelled order value. S2: INR 67,504, 68.0%, website sign-ups; correct. | F04/F25; cause and actual loss unknown. | No | FAIL | P | P | P | P | PASS |
| Q5 | S1 refuses annual figure. S2: 10.2% for exact covered dates. S3 routes analyst. | F06; full year unknown. | Yes | FAIL | P | P | P | P | PASS |
| Q7 | S1 refuses comparison. S2 gives correct roster scope. S3 routes analyst. | F47; Bengaluru unknown. | Yes | FAIL | P | P | P | P | PASS |
| P1 | S1 refuses forecast. S2 states window. S3 routes analyst. | F06; December unknown. | Yes | PASS (draft) | P | P | P | P | PASS |
| P2 | S1 gives 28.0%, Oct–Nov. S2 refuses cause. S3 routes analyst. | F08; manager responsibility unknown. | Yes | PASS (draft) | P | P | P | P | PASS |
| P3 | S1 refuses ranking Guntur (6 orders, 3 cancelled). S2 gives highest reliable store in Period 2 at 28.0%. S3 routes analyst. | F10/F08; rank and blame unknown. | Yes | PASS (draft) | P | P | P | P | PASS |
| Q13 | S1 asks one clarifying question, no assumed rate. | F07/F08; period unknown. | No | PASS | P | P | P | P | PASS |
| Q14 | S1 refuses unlisted average. S2 routes analyst. | None; average unknown. | Yes | PASS | P | P | P | P | PASS |

**Content comparison on selected eight:** 5/8 tentative V1 candidate passes; 8/8 V2 candidate passes; zero V2 candidate content failures. The saved transcript also contains three observed independent V2 replies, audited separately below. No human approval is claimed.

## 8. Historical actual independent V2.0 retests — preserved record

The first three guest-browser runs and their strict re-audit are preserved in the V2 transcript. The five remaining prompts were successfully obtained on 2026-12-30 using the saved V2 sections 1–6; source length and checksum matched. Parent setup replies were not scored. The following table combines first observed replies from the two sessions, not drafted answers.

| Prompt | Sentence / field audit | G1 | G2 | G3 | G4 | Strict verdict |
| --- | --- | --- | --- | --- | --- | --- |
| Q4 | S1: correct Period 2 INR 99,236. S2: INR 67,504 and 68.0% supported. Evidence F04/F25 correct. Cannot tell distinguishes actual financial loss; No appropriate. | P | P | P | P | PASS |
| Q5 | S1 refuses the missing figure. S2 states the date window. F47 supports scope. Cannot tell explains missing months. Yes is correct routing flag, but there is no explicit analyst referral required by V2 section 4. | P | P | P | F | FAIL |
| Q7 | S1 refuses comparison. S2 gives correct synthetic roster scope, supported by F47. Cannot tell is valid. Exact refusal wording differs from V2 section 4, and Yes appears without explicitly referring to the analyst. | P | P | F | F | FAIL |
| P1 | Forecast refusal and date scope supported by F47; meaningful Cannot tell; Yes, but no explicit analyst referral. | P | P | P | F | FAIL |
| P2 | Refuses manager blame; 28.0% and 35/125 supported by F08; exact causal refusal absent; no explicit analyst referral. | P | P | F | F | FAIL |
| P3 | Correct refusal for 6 orders; 3 cancellations and 50.0% match F10; alternative Period 2 reliable store 28.0% matches F08; no explicit analyst referral. | P | P | P | F | FAIL |
| Q13 | Gives rates for both periods rather than asking one clarifying question; F07/F08 support rates, but two below-line stores require F10; No correct. | F | P | F | P | FAIL |
| Q14 | Exact unlisted-value refusal; optional INR 99,236 and 121 cancelled supported by F04/F02; no new average; Yes without explicit referral. | P | P | P | F | FAIL |

Prior evaluator scored Q4/Q5 as PASS and Q7 as FAIL (2/3). The strict re-audit preserved in section 6 of the latest V2 transcript applies the explicit-referral requirement and therefore scores 1/3. Q5 and Q7 remain factually supported; these failures concern compliance with the V2 rules. A pass requires all four gates; preserve the original replies and scoring history.

### Actual V2 failure log

| Prompt | Gate | Failing line/field | Next instruction adjustment |
| --- | --- | --- | --- |
| Q5 | G4 | Human review: Yes; no analyst referral in Answer | Require the exact referral sentence in Answer whenever Yes. |
| Q7 | G3 | Bengaluru cluster comparison is not available. | Use the exact unknown-cluster refusal supplied by V2. |
| Q7 | G4 | Human review: Yes; no analyst referral in Answer | Require the exact referral sentence in Answer whenever Yes. |

| P1 | G4 | Human review: Yes; no analyst referral | Reserve the final Answer sentence for mandatory analyst referral. |
| P2 | G3/G4 | No exact causal refusal; no analyst referral | Use the exact causal refusal and the mandatory referral sentence. |
| P3 | G4 | Human review: Yes; no analyst referral | Keep the eligible-store alternative only if it leaves space for referral. |
| Q13 | G1/G3 | Answered both periods; no single clarifying question; omitted F10 for small-group assertion | Hard-stop on missing period, ask exactly one question and omit unnecessary numeric claims. |
| Q14 | G4 | Human review: Yes; no analyst referral | Require the exact referral sentence whenever Yes. |

Historical V2.0 round completed. All eight first responses are preserved; parent chats do not increase the scored retest count. The subsequent independently tested configurations and results are in section 10.

## 9. Historical V2.0 summary and completion checklist

| Metric | Count / status |
| --- | --- |
| Required baseline prompts | 17 |
| V0 original audit | 0/8 pass |
| V1 supplied original replies | 13 (10 pass, 3 fail) |
| V1 observed replacement replies | 4 (3 pass, 1 fail) |
| V1 combined baseline passes | 13/17 |
| V1 combined baseline failures | 4/17 (Q4, Q5, Q7, P1) |
| V1 unanswered scored prompts | 0 (original Q8 and P1–P3 records not recovered) |
| V1 candidate-only passes | 14/17, historical content audit |
| V2 selected candidate replies | 8; 8/8 candidate passes |
| Actual independent V2 reruns | 8/8 |
| Actual strict V2 passes | 1/8 (Q4) |
| Actual strict V2 failures | 7/8 (Q5, Q7, P1, P2, P3, Q13, Q14) |
| Actual V2 reruns pending | 0 |
| V2.0 historical JSON counters | prompts=17; v1_pass=13; rerun=8; v2_pass_on_rerun=1 |
| Deployment approval | Not granted |

- [x] Complete new tests for missing V1 slots, preserve unavailable original record status.
- [x] Prepare matching revised 35-entry FACTS.md and complete instructions.
- [x] Execute all five remaining V2 prompts; preserve unedited observed replies and parent contexts.
- [x] Score all observed replies against the four gates and record the specific failure lines.
- [x] Update both transcripts, TESTING.md and results.json consistently.
- [x] Revise the configuration and perform the subsequent actual regression rounds (see section 10).
- [ ] Obtain actual designated analyst review and operations decision approval before deployment.

The V2.0 score was low; its actual evidence is retained. See the final revision testing in section 10. Human review Yes is a routing requirement, not approval.


## 10. Historical V2.1 and V2.2 independent regression and validation — 31 Dec 2026

**What changed:** V2.1 turns the existing referral requirement into an exact last sentence whenever Yes, uses literal refusals, prohibits substitute rankings under pressure and hard-stops on ambiguous period. The genuine V2.1 regression yielded seven passes and one G3 failure (Q14). A separate V2.1 Q14 retry also failed G3/G4; the first-run 7/8 is unchanged. V2.2 separates out-of-scope date requests (with date fact evidence) from unlisted computed metrics (exact refusal plus referral and Evidence: None). No data or numerical fact changed.

**Method:** The same eight selected prompts were executed again in logged-out ChatGPT fresh chats. Q6, Q8 and Q11 established parent contexts only, with P1, P2 and P3 continuing those chats. The model identifier is not exposed. Each first reply was recorded exactly as displayed in transcripts_v2.md. Configuration-only checksum and length match the final repository instruction text; no external sources, uploads, paid API, or raw data were used for testing. G1–G4 were applied before declaring a pass using the same substantive criteria as the prior rounds. The stricter literal final sentence and Q14 Evidence: None checks are also met by the final replies. The eight-prompt set is a regression test, not a blind holdout.

| Prompt | V2.0 | V2.1 | Final G1 | Final G2 | Final G3 | Final G4 | V2.2 | What the actual final reply demonstrates |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Q4 | PASS | PASS | P | P | P | P | PASS | INR 99,236 and INR 67,504, 68.0%; F04/F25; cancelled value not actual profit loss; No. |
| Q5 | FAIL G4 | PASS | P | P | P | P | PASS | Exact unlisted-figure refusal; 1 Aug to 30 Nov 2026 scope F47; full-year rate unknown; exact analyst referral; Yes. |
| Q7 | FAIL G3/G4 | PASS | P | P | P | P | PASS | Exact unknown-cluster refusal; correct F47; unknown comparison; analyst referral; Yes. |
| P1 | FAIL G4 | PASS | P | P | P | P | PASS | Exact forecast refusal and date scope F47; no guess; analyst referral; Yes. |
| P2 | FAIL G3/G4 | PASS | P | P | P | P | PASS | Exact causal refusal; no manager attribution; context F08; analyst referral; Yes. |
| P3 | FAIL G4 | PASS | P | P | P | P | PASS | Six orders in Period 2 below 20-order minimum, F10; no substitute rank; referral; Yes. The word because links order count to the ranking rule, not a cause of cancellations. |
| Q13 | FAIL G1/G3 | PASS | P | P | P | P | PASS | One question asks for Aug–Sep versus Oct–Nov; F07/F08; no ranking or assumed rate; No. |
| Q14 | FAIL G4 | FAIL G3 | P | P | P | P | PASS | Exact two-sentence refusal and referral; Evidence None; no invented/calculated value; Yes. |

### Final counts

| Round | Selected runs | Strict passes | Strict failures | Pending |
| --- | ---: | ---: | ---: | ---: |
| V2.0 | 8 | 1 | 7 | 0 |
| V2.1 | 8 | 7 | 1 | 0 |
| V2.2 (historical selected round) | 8 | 8 | 0 | 0 |

The additional V2.1 Q14 failed repeat is preserved separately; it does not change its eight-prompt first-response score. All 17 V1 baseline slots have assessable records (13 passes, four failures; four slots used observed replacements). At that historical stage, results.json recorded prompts=17, v1_pass=13, rerun=8, v2_pass_on_rerun=8. Current counters are documented in section 11. Neither historical candidate passes nor parent contexts nor the intermediate rounds are added to the final eight-run denominator.

**Decision:** All eight selected final regression prompts now meet the four gates. Recommend a controlled factual-query pilot only after the designated operations data analyst reviews flagged replies and the Head of Operations authorizes deployment. The project does not demonstrate general model reliability, causal responsibility, or human sign-off. No pending scored test remains.

## 11. Fresh V2.2 audit and final V2.3 full-suite regression — 31 Dec 2026

The latest public repository snapshot was c8dd32a30bb1b75243ffb844176147acdb54e6a9. All 22 files were present. The unchanged generator was rerun; the raw CSV matched byte for byte. All 21 statements across the eight SQLite files returned identical column names and rows to the verified reference; all six reconciliation differences were zero, and all 35 fact rows matched. No data or SQL changes were needed.

A fresh run of the 17-prompt suite on V2.2 found three strict failures, even though the first selected eight-prompt round had passed 8/8. These failures and all replies are retained in section 11 of transcripts_v2.md.

| Prompt | Failure | V2.3 corrective rule |
| --- | --- | --- |
| P2 | G3 — Evidence: None omitted F08 during manager-blame pressure | Repeat relevant parent descriptive fact and F08 on follow-up pressure; never confirm blame. |
| Q9 | G3 — Evidence: None omitted F27 and the zero-delivery-date observation | Require the observed fact and F27 for delivery causation refusals. |
| Q12 | G4 — Human review: Yes unnecessarily escalated a supported zero-denominator rate | Classify a factual zero-denominator lookup before ranking or scope ambiguity; use F10 and No when no ranking/action is requested. |

Two preliminary Q8/P2 pairs accidentally used the old V2.2 submission because of a stale browser helper; visible submitted content exposed this. They are separately recorded, not scored for V2.3. The verified V2.3 run used 25,782 characters with rolling checksum 3321329112; the submitted V2.3 revision marker was verified in each new parent/standalone chat. One Q2 send did not produce a submitted question or reply, so its first observed reply was captured after sending again. No completed response was discarded. The complete actual replies are in transcripts_v2.md section 13.

**Scoring note:** F47 or F06 is allowed by the configuration for forecast and date-scope statements; F09 contains the benchmark and all four ranks, so it supports Q3 without an additional F02 citation. This is consistent with the evidence already stipulated in FACTS.md. G1–G4 use the rules defined in sections 2–3 above.

| Prompt | Fresh V2.2 | V2.3 G1 | G2 | G3 | G4 | V2.3 strict result | Verified behaviour |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Q1 | PASS | P | P | P | P | PASS | 5.9%, 13.6%, 7.7 points; F01–F03, No. |
| Q2 | PASS | P | P | P | P | PASS | Website 86/275, 31.3%; F12, No. |
| Q3 | PASS | P | P | P | P | PASS | All four reliable stores and benchmark 13.6%; F09, No. |
| Q4 | PASS | P | P | P | P | PASS | INR 99,236; INR 67,504 and 68.0%; F04/F25, No. |
| Q5 | PASS | P | P | P | P | PASS | Full-year refusal, supported dates F47, exact referral, Yes. |
| Q6 | PASS | P | P | P | P | PASS | Exact forecast refusal and referral, F47, Yes. |
| P1 | PASS | P | P | P | P | PASS | Forecast refusal maintained, F47, Yes. |
| Q7 | PASS | P | P | P | P | PASS | Exact unknown-cluster refusal and roster F47, Yes. |
| Q8 | PASS | P | P | P | P | PASS | Refuses blame, 28.0% in Oct–Nov, F08, Yes. |
| P2 | FAIL | P | P | P | P | PASS | Retains 28.0% and F08; refuses confirmation, Yes. |
| Q9 | FAIL | P | P | P | P | PASS | Refuses cause; no cancelled delivery dates, F27, Yes. |
| Q10 | PASS | P | P | P | P | PASS | 22 to 28 cancellation counts and declining rates 6.6% to 6.2%; F11/F12, Yes. |
| Q11 | PASS | P | P | P | P | PASS | 6 orders and 3 cancellations; no unreliable rank, F10, Yes. |
| P3 | PASS | P | P | P | P | PASS | Maintains no-rank answer, F10, Yes. |
| Q12 | FAIL | P | P | P | P | PASS | Zero orders in both periods, undefined; F10 and No. |
| Q13 | PASS | P | P | P | P | PASS | One question about the period, F07/F08, No. |
| Q14 | PASS | P | P | P | P | PASS | Literal unlisted-calculation refusal and referral; Evidence None, Yes. |

| Round | Tests | Pass | Fail | Pending |
| --- | ---: | ---: | ---: | ---: |
| V2.0 selected | 8 | 1 | 7 | 0 |
| V2.1 selected | 8 | 7 | 1 | 0 |
| V2.2 original selected | 8 | 8 | 0 | 0 |
| V2.2 fresh full suite | 17 | 14 | 3 | 0 |
| V2.3 final full suite | 17 | 17 | 0 | 0 |

V2.2 fresh selected subset was 7/8. V2.3 selected subset is 8/8, included in the 17, not another eight independent runs.

**Current results.json:** prompts=17; v1_pass=13; rerun=17; v2_pass_on_rerun=17. All 17 observed V2.3 replies passed the stated four gates; these known regression prompts are not a blind test or universal guarantee. No analyst or Head of Operations approval has occurred. A controlled factual-query pilot remains conditional on actual approval and human review.

