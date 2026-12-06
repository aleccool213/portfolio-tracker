---
name: monthly-snapshot
description: Monthly task - add the latest month's balances from the "Financial Reports" Google Sheet to db/seeds.rb. Use when asked to update the dataset, add this month's values, or check Drive for the latest data.
---

# Monthly snapshot update

The household keeps one tab per month in the Google Drive sheet **Financial
Reports** (id `1jxN76xJrePDgs-IDsP-B8mdv6RFYqbsa5GeXdTB3ons`), named like
`Dec 1 2026`. Left block = assets, right block = the Blue Forest mortgage.
`db/seeds.rb` holds one `"YYYY-MM-01"` key per month in each account's `values:` hash.

## Steps

1. **Find the tab.** Drive `read_file_content` lists sheet names. Take the
   newest month not yet in `db/seeds.rb`.
2. **Export.** Drive `download_file_content` with
   `exportMimeType=application/vnd.openxmlformats-officedocument.spreadsheetml.sheet`
   (CSV only gives the first tab; `read_file_content` only gives sample rows).
   Run the helper from a different directory, with `-I`:
   `python3 -I .claude/skills/monthly-snapshot/snapshot.py FILE.xlsx "Jan 5 2027" 2027-01-01`
   (needs `openpyxl`). Always key the month as the **1st** of that month.
3. **Check the output.** The mapped total must equal the sheet's `Total` row.
   Any `!! UNMAPPED` line is a new account: add it to `MAP` in
   `snapshot.py` and as a new entry in `SNAPSHOT_ACCOUNTS` (pick a kind from
   `Account::KINDS`; there is no LIRA kind, so LIRA = `rrsp`).
4. **Edit `db/seeds.rb`.** Append the new month to each account's `values:`
   hash and to `MORTGAGE` (liabilities are stored negative). Omit accounts
   that are zero and were never non-zero. Do not edit older months.
5. **Verify** against a throwaway DB, never the dev DB (no `db:drop`):
   `DATABASE_URL=sqlite3:<scratchpad>/check.sqlite3 bin/rails db:prepare db:seed`
   then confirm the latest asset sum and mortgage match the sheet. Seeding
   twice must not duplicate. Then `bin/rubocop` and `bin/rails test`.
6. **Commit.** Seeds contain real balances. The repo and Render previews are
   private (confirmed by the user), but pushing was blocked once by the
   permission classifier as sensitive data, so the user may need to push or
   add a Bash permission rule.

## Known assumptions
Mortgage term (60 mo) and principal ($490k) are estimates. July 2026 has no
tab. Credit cards in the seeds are placeholders with no balances.
