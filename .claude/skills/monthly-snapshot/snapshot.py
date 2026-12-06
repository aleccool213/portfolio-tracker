#!/usr/bin/env python3
"""Print seed lines for one month of the "Financial Reports" sheet.

Usage: python3 -I snapshot.py FILE.xlsx "Dec 1 2026" 2026-12-01
Prints `"YYYY-MM-01" => amount` per db/seeds.rb account (paste into that
account's `values:` hash), the mortgage line, and totals to check against
the sheet's own "Total" row. Unmapped sheet rows are reported, not dropped.
"""
import sys
import openpyxl

# sheet label -> (seeds.rb name, institution)
MAP = {
    "Z - LIRA - WS": ("Zeena LIRA", "Wealthsimple"),
    "Z - RRSP - WS": ("Zeena RRSP", "Wealthsimple"),
    "Z - TFSA - WS": ("Zeena TFSA", "Wealthsimple"),
    "Z - TFSA TRADE - WS": ("Zeena TFSA Trade", "Wealthsimple"),
    "Z - TFSA TRADE 2 - WS": ("Zeena TFSA Trade 2", "Wealthsimple"),
    "Z - TFSA Portfolio - WS": ("Zeena TFSA Portfolio", "Wealthsimple"),
    "Z - SAVE - SIMPLII": ("Zeena Savings", "Simplii"),
    "A - RRSP - Manulife": ("Alec RRSP", "Manulife"),
    "A - RRSP - WS": ("Alec RRSP", "Wealthsimple"),
    "A - CASH - WS": ("Alec Cash", "Wealthsimple"),
    "A - TFSA TRADE - WS": ("Alec TFSA Trade", "Wealthsimple"),
    "A - PERSONAL TRADE - WS": ("Alec Personal Trade", "Wealthsimple"),
    "A - TFSA LOW RISK - WS": ("Alec TFSA Low Risk", "Wealthsimple"),
    "A - Wise": ("Alec Wise", "Wise"),
    "A - Shareworks": ("Alec Shareworks", "Shareworks"),
    "AZ - RESP - WS": ("Family RESP", "Wealthsimple"),
    "AZ - Spousal RRSP - WS": ("Spousal RRSP", "Wealthsimple"),
    "AZ - Spousal RRSP 2 - WS": ("Spousal RRSP 2", "Wealthsimple"),
    "AZ - Weston Trust": ("Weston Trust", "Weston"),
}

path, sheet, date = sys.argv[1:4]
ws = openpyxl.load_workbook(path, data_only=True)[sheet]
total = 0.0
for r in ws.iter_rows(min_row=2, max_col=5, values_only=True):
    label = (r[0] or "").strip()
    if (r[3] or "").strip() == "Blue Forest Mortgage":
        print(f'MORTGAGE  "{date}" => -{round(float(r[4]), 2)}')
    if not label or r[1] is None or label.startswith("Total"):
        continue
    amount = round(float(r[1]), 2)
    if label in MAP:
        name, inst = MAP[label]
        total += amount
        print(f'{name} ({inst})  "{date}" => {amount}')
    elif amount:
        print(f"!! UNMAPPED non-zero row: {label} = {amount}")
print(f"\nMapped asset total: {total:,.2f}  (compare to the sheet's Total row)")
