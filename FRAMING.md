# FRAMING.md

## The question

Between 1 Aug to 30 Sep 2026 (Period 1) and 1 Oct to 30 Nov 2026 (Period 2), did the cancellation rate rise, and which group of orders (store, sign-up channel or store type, comparing only groups with 20 or more orders) carries the rise?

## Hypotheses

| # | Hypothesis | Column(s) | Test | Where answered |
| --- | --- | --- | --- | --- |
| 1 | One store drives the rise (for example Vijayawada Central) | `store_code`, `status`, `order_date`, `customers.sign_up_channel` | Compare each reliable store's rate across the two periods; compare Vijayawada Central's website sign-up orders with its other orders. | `sql/02_by_store.sql`, `sql/08_extra_facts.sql` |
| 2 | App sign-up customers changed behaviour | `customers.sign_up_channel`, `status`, `order_date` | Compare the app sign-up channel's cancellation rate in Period 1 and Period 2. | `sql/03_by_channel.sql` |
| 3 | Orders from website sign-ups at dark stores carry the rise | `stores.store_type`, `customers.sign_up_channel`, `status`, `order_date` | Compare the rates of dark-store website orders across both periods and with all other orders, including unregistered orders. | `sql/04_store_type_channel.sql`, `sql/08_extra_facts.sql` |
| 4 | A new, small store (Guntur Brodipet) is the worst in the cluster | `store_code`, `stores.date_opened`, `status`, `order_date` | Rank stores by rate, but only stores with 20 or more orders in the relevant period. Cannot be tested as a reliable ranking: Guntur Brodipet has 6 orders in Period 2, so it is below the line. | `sql/02_by_store.sql` |
| 5 | Slow delivery caused the cancellations | `delivery_date` (blank when cancelled), `order_date`, `status` | **Cannot be tested.** Cancelled orders have no delivery date, and no column records dispatch time, promised delivery time or the reason for a cancellation. | `FACTS.md` cannot-answer table |

Hypotheses 4 and 5 cannot be tested as stated; the reasons are in the last two rows. Hypotheses 1 and 2 test descriptive cancellation patterns, not manager responsibility or the causal impact of promotional offers.
