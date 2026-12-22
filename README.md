# Critical Data Element Quality Rules Engine

A data-quality rules engine over simulated financial trades, testing completeness, validity, consistency and uniqueness of critical data elements and profiling exceptions by source feed.

**Data:** labelled simulated data generated in `analysis.py` (seed 42); no real company or client data.

## Method
Generated 20,000 labelled simulated trades with seeded defects. Applied five explicit rules, measured exception and pass rates per rule, and profiled failures by source feed for root-cause analysis. SQL equivalents are in `queries.sql`.

## Findings
- 1,265 of 20,000 records (6.33%) failed at least one critical-data-element rule.
- Worst rule: Completeness: counterparty LEI present at 3.58% exceptions.
- FEED_C exception rate 20.85% vs FEED_A 2.79%, pointing remediation at one producer feed rather than downstream users.

## Limitations
Simulated defects and thresholds; production use needs agreed critical data elements, tolerances, ownership and remediation SLAs.

## How to run
```bash
pip install pandas numpy scipy
python3 analysis.py
```
Outputs are written to `outputs/` and source extracts to `data/`.

## Action and impact
Finding: 6.32% of simulated trades failed a rule; all 717 missing counterparty LEIs sat on FEED_C. Action: modelled LEI backfill/enrichment at source with a reject gate for incomplete records. Impact: exception rate falls to 2.81%, removing 703 of 1,265 exceptions before downstream reporting. Simulated data, scenario not a live production result.
