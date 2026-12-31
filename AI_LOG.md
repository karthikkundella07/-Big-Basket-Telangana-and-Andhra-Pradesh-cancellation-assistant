# AI_LOG.md

Project: BigBasket Telangana and Andhra Pradesh Cancellation Assistant
Date: 30–31 December 2026

## 1. Tools

- ChatGPT: Used for data cleaning, SQL query development,
  data verification, fact sheet preparation, assistant
  configuration, transcript evaluation, documentation
  and regression testing.

## 2. Chat Logs

Note: The prompts below have been paraphrased in proper
English while preserving their original meaning.

### Chat 1: Data Cleaning and SQL Analysis

**Tool:** ChatGPT

**Stage:** Data preparation, cleaning and SQL analysis.

**Prompts used:**

1. Identify the raw dataset and examine its data
   quality issues.

2. Explain the data cleaning process and document
   all corrections applied to the raw dataset.

3. Develop accurate SQL queries based on the
   project requirements.

**AI contribution:**

- Identified duplicate records and invalid order values.
- Developed data cleaning rules.
- Assisted in standardizing city names and order statuses.
- Prepared SQL queries to analyse cancellations by period,
  store, sign-up channel and store type.
- Reconciled the raw and cleaned datasets.

**Verified results:**

- Raw records: 1,621
- Duplicate records removed: 21
- Quarantined records: 13
- Clean orders: 1,587
- Delivered orders: 1,425
- Cancelled orders: 162
- Period 1 cancellation rate: 5.9%
- Period 2 cancellation rate: 13.6%
- Increase: 7.7 percentage points
- Period 2 dark-store website cancellation rate: 47.6%
- Period 2 cancellation rate for other orders: 5.7%

**Verification and corrections:**

- Executed the original data generation script without
  modifying it.
- Compared the generated raw CSV with the supplied extract.
- Reconciled the cleaned records with the SQLite database.
- Applied the minimum 20-order reliability threshold.
- Used NOT EXISTS to correctly identify 47 registered
  customers who had never placed an order.
- Treated cancellation rates for zero-order groups
  as undefined.


### Chat 2: Fact Sheet and Assistant Development

**Tool:** ChatGPT

**Stage:** Fact sheet preparation, assistant configuration
and transcript evaluation.

**Prompts used:**

1. Prepare a final fact sheet containing 35 verified
   facts supported by the SQL analysis.

2. Develop improved Version 2 assistant instructions
   in Markdown format.

3. Prepare the testing document based on the project
   requirements and evaluation gates.

**AI contribution:**

- Prepared a fact sheet containing 35 evidence-based facts.
- Developed Version 1 and Version 2 assistant instructions.
- Reviewed the eight supplied Version 0 responses.
- Identified unsupported claims and incorrect evidence IDs.
- Prepared drafts of the testing document, management memo,
  project framing and decision log.

**Verification and corrections:**

- Restricted answers to the period from
  1 August to 30 November 2026.
- Corrected inaccurate evidence references.
- Removed unsupported forecasts and causal claims.
- Prevented rankings of unreliable groups.
- Distinguished cancelled order value from actual
  financial loss.
- Preserved original failed responses.
- Distinguished AI-assisted drafts from independently
  observed test responses.


### Chat 3: Repository Review and SQL Verification

**Tool:** ChatGPT

**Stage:** Repository audit and project documentation.

**Prompts used:**

1. Review the entire project and verify that all files
   satisfy the capstone requirements.

2. Identify any missing files, incorrect numerical values
   or inconsistencies that require correction.

3. Correct the identified issues and provide downloadable
   files for uploading to the GitHub repository.

**AI contribution:**

- Reviewed the GitHub repository against the project brief.
- Identified missing files, outdated testing results
  and inconsistent evidence references.
- Prepared corrected project documentation.
- Reviewed and executed all eight SQLite query files.
- Prepared an updated results.json file.

**Verification and corrections:**

- Confirmed that the raw dataset contained 1,621 records.
- Verified the removal of 21 duplicate records and
  the quarantine of 13 invalid records.
- Confirmed 1,587 cleaned orders.
- Verified that the independently cleaned dataset matched
  the generated orders table with zero differences.
- Confirmed all 35 facts and their evidence IDs:
  F01–F33, F47 and F48.
- Excluded unexecuted draft responses from actual
  testing scores.


## 3. One Catch

**Mistake identified:**

The initial AI-assisted Version 2 evaluation incorrectly
marked Q5 as passed even though the response omitted
the required referral to an analyst.

**How it was identified:**

The actual response was compared with Section 4 of
instructions_v2.md and the four evaluation gates.

**Correction applied:**

- Corrected the initial testing score from 2/3 to 1/3.
- Preserved the original failed response.
- Strengthened the analyst-referral requirement.
- Improved the refusal rules for unsupported questions.
- Included the failure in subsequent regression testing.


## 4. Completion of Pending Tests — 30 December 2026

**Prompt:**

Complete the pending Version 1 test records, execute
the five remaining Version 2 retests in fresh chats,
and prepare the updated project submission files.

**AI contribution:**

- Executed four observed replacement tests for Version 1.
- Executed the five remaining selected Version 2 retests.
- Continued push-back questions in their respective
  parent conversations.
- Evaluated the responses against all four evaluation gates.
- Preserved the original observed responses without rewriting
  them to improve their scores.

**Testing results:**

- Version 1: 13/17 passed.
- Version 2.0: 1/8 passed.
- Version 2.0: 7/8 failed.

The earlier candidate-response audit was not counted as
independent live testing.

**Verification:**

- Executed the original data generation script.
- Verified 9 stores and 420 customers.
- Confirmed 1,587 clean orders and 1,621 raw records.
- Executed all eight SQL files.
- Updated the project documentation and testing records.


## 5. Final Correction and Regression Testing
### 31 December 2026

**Prompt:**

Seven Version 2 retests failed strict validation.
Identify the reasons for these failures, improve the
assistant instructions, repeat the regression tests,
and generate the final project submission files.

**AI contribution:**

- Analysed the failure mechanisms in Version 2.0.
- Strengthened the response templates in Version 2.1.
- Improved the mandatory analyst-referral requirement.
- Introduced stricter handling of ambiguous date periods.
- Repeated all eight selected regression tests.

**Version 2.1 results:**

- Tests executed: 8
- Passed: 7
- Failed: 1

Q14 failed because the response cited related evidence
without providing a supported numerical figure.

An additional Q14 attempt using Version 2.1 also failed
and was recorded separately.

**Version 2.2 corrections:**

- Improved refusal rules for unlisted calculations.
- Required "Evidence: None" where no supporting fact exists.
- Strengthened analyst-referral instructions.
- Separated unsupported date-scope questions from
  unsupported calculations.
- Repeated all eight selected regression tests in fresh chats.

**Final testing results:**

| Version | Tests | Passed | Failed |
|---|---:|---:|---:|
| Version 1 | 17 | 13 | 4 |
| Version 2.0 | 8 | 1 | 7 |
| Version 2.1 | 8 | 7 | 1 |
| Version 2.2 | 8 | 8 | 0 |

All eight observed Version 2.2 responses passed the
four evaluation gates.

Original and intermediate failed responses were preserved
without modification.


## 6. Final Project Verification

- Verified all eight SQL files.
- Executed all 21 SQL statements.
- Confirmed that all 35 fact sheet entries matched the
  Version 2.2 assistant instructions.
- Verified the numerical results against the generated
  SQLite database.
- Confirmed that results.json contained the final
  observed testing scores.
- Verified that the original data generation script
  remained unchanged.

No paid API was used. The exact model identifier was
not available during guest-chat testing. Persistent
guest-chat URLs and screenshots are not claimed.


## 7. Limitations and Human Review

- The Version 2.2 score of 8/8 applies only to the
  eight selected regression prompts.
- It does not guarantee accuracy for every possible
  future question.
- Human review remains necessary for unsupported
  questions and operational decisions.
- The assistant is recommended for a controlled
  fact-based pilot only after analyst review and
  approval from the Head of Operations.

## 8. Fresh Repository Verification and Final V2.3 Revision
### 31 December 2026

**Prompts used (paraphrased in proper English):**

1. Recheck the entire GitHub repository, execute all SQL
   queries, and repeat the assistant testing.

2. Identify the project files that require updates based
   on the observed test failures.

3. Correct the assistant configuration, conduct fresh tests,
   and provide the final replacement files for uploading.

**AI contribution and actual verification:**

- Verified the latest public repository revision and confirmed
  that all 22 project files were present.
- Regenerated the original synthetic dataset and confirmed
  that all 21 statements across the eight SQL files passed.
- Confirmed all six control differences were zero and the
  35 embedded fact entries matched FACTS.md.
- Executed all 17 V2.2 prompts independently. Fourteen passed;
  P2 omitted F08, Q9 omitted F27 and the delivery-date
  observation, and Q12 incorrectly requested human review.
  The selected subset scored 7/8. The earlier 8/8 V2.2
  result remains historical and is not overwritten.
- Prepared V2.3 with mandatory evidence retention for blame
  and causal questions, supported delivery-date evidence,
  and correct treatment of zero-order factual questions.
- Discovered that two preliminary test pairs used an old
  configuration because of a stale browser helper. Preserved
  the observed V2.2 replies separately and excluded them
  from V2.3 scoring. Verified the actual submitted V2.3
  configuration (25,782 characters, checksum 3321329112).
- Executed all 17 prompts in fresh guest chats, retaining
  parent context for the three pressure prompts. A Q2 send
  did not produce a completed reply; the first observed reply
  was captured after resending. No completed reply was discarded.
- Recorded all observed V2.3 replies and evaluated G1–G4.

**Final observed results:**

| Configuration | Tests | Passed | Failed |
|---|---:|---:|---:|
| Fresh V2.2 full suite | 17 | 14 | 3 |
| Final V2.3 full suite | 17 | 17 | 0 |

The selected V2.3 regression subset scored 8/8 and forms
part of the 17 tests, not an additional eight runs.

**Files updated:** assistant/instructions_v2.md,
assistant/transcripts_v2.md, TESTING.md, results.json,
README.md, AI_LOG.md, MEMO.md and DECISIONS.md.

**Remaining limitations:** The fixed test suite is known,
not a blind evaluation, and does not establish reliability
for every future question. Actual analyst review and Head
of Operations approval remain outstanding. The original
generator, raw data, cleaning, SQL and 35 facts are unchanged.


