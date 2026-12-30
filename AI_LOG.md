# AI_LOG.md

Project: BigBasket Telangana and Andhra Pradesh
Cancellation Assistant

Date: 2026-12-30

## 1. Tools

- ChatGPT: Used for understanding project requirements,
  data cleaning, SQL query development, result verification,
  fact sheet preparation, assistant configuration,
  testing review and project documentation.

## 2. Chat Logs

Note: The prompts below are paraphrased for clarity.

### Chat 1: Data Cleaning and SQL Analysis

**Tool:** ChatGPT

**Stage:** Data preparation, cleaning and SQL analysis.

**Prompts used:**

1. Identify the data quality issues in the raw dataset
   and explain the appropriate cleaning methods.

2. Develop accurate SQL queries based on the project
   requirements and the supplied SQLite database.

3. Execute the SQL queries and verify the results
   against the cleaned dataset.

**AI contribution:**

- Assisted in identifying duplicate records, missing
  values and invalid order values.
- Helped standardize city names, order statuses,
  date formats and customer ratings.
- Assisted in reconciling raw and cleaned records.
- Developed SQL queries for cancellation analysis.
- Helped analyze cancellation patterns across stores,
  sign-up channels and store types.

**Results:**

- Raw records: 1,621
- Duplicate records removed: 21
- Quarantined records: 13
- Clean orders: 1,587
- Delivered orders: 1,425
- Cancelled orders: 162
- Period 1 cancellation rate: 5.9%
- Period 2 cancellation rate: 13.6%
- Increase: 7.7 percentage points

**Verification and corrections:**

- Applied the cleaning and rounding rules specified
  in the project brief.
- Applied the minimum 20-order reliability threshold.
- Treated cancellation rates for zero-order groups
  as undefined.
- Used NOT EXISTS to avoid the NULL-related issue
  associated with NOT IN.


### Chat 2: Fact Sheet and Assistant Development

**Tool:** ChatGPT

**Stage:** Fact sheet preparation and assistant configuration.

**Prompts used:**

1. Prepare evidence-based assistant instructions using
   the verified facts and project requirements.

2. Develop Version 2 of the assistant instructions
   with improved guardrails and response accuracy.

3. Review the assistant instructions and identify
   any unsupported claims or inconsistencies.

**AI contribution:**

- Assisted in preparing the fact sheet.
- Helped develop Version 1 assistant instructions.
- Assisted in improving Version 2 instructions.
- Introduced evidence-based response rules.
- Added restrictions against unsupported forecasts,
  causal claims and unreliable rankings.
- Structured assistant responses into four fields:
  Answer, Evidence, Cannot tell and Human review.

**Verification and corrections:**

- Required supporting fact IDs for factual claims.
- Ensured numerical answers follow the fact sheet.
- Established refusal rules for unsupported questions.
- Restricted unsupported judgments about store managers.
- Prevented the ranking of unreliable groups.


### Chat 3: Testing and Project Documentation

**Tool:** ChatGPT

**Stage:** Assistant testing, documentation and
GitHub repository preparation.

**Prompts used:**

1. Prepare the testing document using the project
   requirements and the four evaluation gates.

2. Create a clear and professional README file
   explaining the project, methodology and findings.

3. Provide step-by-step guidance for organizing
   and uploading the required files to GitHub.

**AI contribution:**

- Assisted in preparing and reviewing assistant
  transcripts.
- Helped identify potential response failures.
- Assisted in documenting the four evaluation gates.
- Helped prepare the management memo.
- Assisted in preparing project documentation.
- Provided guidance on GitHub repository organization.
- Extracted the original generate_data.py script
  from the supplied project brief.

**Verification and corrections:**

- Distinguished draft responses from actual test results.
- Avoided counting unperformed tests as successful.
- Retained the original data generation script.
- Required final testing scores to reflect actual
  recorded test results.


## 3. One Catch

- AI initially treated draft assistant responses as
  potentially ready for submission.
- Reviewing the testing requirements revealed that
  draft responses were not evidence of independent tests.
- Corrected this by separating draft responses from actual
  retests and recording only verified test results.
