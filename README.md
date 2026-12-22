# Multi-Touch Attribution & ROAS Audit for Google, Meta & TikTok Ads (SQL + Python)

By **Sarthak Anand**

> **Sample project with synthetic data.** Northpeak Outdoor is a fictional DTC brand; orders, touchpoints and spend are generated.

- **Read the executed notebook:** https://anandsarthak.github.io/ads-attribution-sql-python/

![Multi-Touch Attribution & ROAS Audit for Google, Meta & TikTok Ads (SQL + Python)](screenshots/P6_roas_by_model.png)

## What it shows

- 9,400 orders, $1.23M revenue, $336K ad spend scored under 6 attribution models in DuckDB SQL
- The ad platforms together claim 105% of all revenue
- Brand search drops from 13.8x ROAS (last-click) to 8.1x (position-based); Meta prospecting is under-credited by last-click

Full write-up: [Case_Study.pdf](Case_Study.pdf).

## Screenshots

![P6_paths](screenshots/P6_paths.png)
![P6_platform_claims](screenshots/P6_platform_claims.png)
![P6_roas_by_model](screenshots/P6_roas_by_model.png)
![P6_weekly_mer](screenshots/P6_weekly_mer.png)

## Project notes

```text
Multi-Touch Attribution & ROAS Audit (SQL + Python) — sample portfolio project
===============================================================================
Files
  Attribution_Analysis.html    Executed notebook. Open in any browser, no install needed.
  Attribution_Analysis.ipynb   Jupyter notebook. Runs the SQL and builds the charts.
  sql/01..06_*.sql             DuckDB SQL: staging, journeys, 6 attribution models, ROAS/CAC,
                               platform reconciliation, paths and weekly trend.
  data/                        orders.csv, touchpoints.csv, ad_spend_daily.csv (synthetic).
  requirements.txt             Python packages.
  Case_Study.pdf               Portfolio write-up of the project.
  cover.png                    1600x1200 portfolio thumbnail.

Run it
  pip install -r requirements.txt
  jupyter notebook Attribution_Analysis.ipynb   (run from this folder, then Run All)
Data is synthetic. Brand is fictional.
```

## Copyright

© 2026 Sarthak Anand. All rights reserved. Published for viewing only: please do not copy, reuse or present any part of it as your own. See [LICENSE](LICENSE).
