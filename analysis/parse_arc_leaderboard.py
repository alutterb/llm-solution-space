"""Turn a saved copy of the ARC Prize leaderboard page into a small table.

Usage: python3 -I analysis/parse_arc_leaderboard.py <saved page.html> > analysis/data/arc-agi-3-leaderboard.csv

The page (https://arcprize.org/leaderboard) holds one card per model with that model's best result
on each benchmark. This keeps the models that have an ARC-AGI-3 score: the lab, the model, the
date on the card, and the score with each of the two harnesses, as percentages. An empty field
means the page shows no score for that harness.
"""
import csv
import html
import json
import re
import sys

page = open(sys.argv[1], encoding="utf-8", errors="replace").read()
rows = []
# Each card starts with the model's key: ["lab", "model", "date"].
for card in re.split(r'<div data-model-key="', page)[1:]:
    lab, model, date = json.loads(html.unescape(card[:card.index('"')]))
    cells = {}
    for column, body in re.findall(r'<td\b[^>]*data-effort-column="([^"]+)"[^>]*>(.*?)</td>', card, flags=re.S):
        text = re.sub(r"<[^>]+>", " ", body)
        cells[column] = html.unescape(text).strip()

    def percent(column):
        match = re.fullmatch(r"([0-9.]+)%", cells.get(column, ""))
        return match.group(1) if match else ""

    standard, adapter = percent("v3_Semi_Private"), percent("adapter")
    if standard or adapter:
        rows.append([lab, model, date[:10], standard, adapter])

rows.sort(key=lambda row: (row[2], row[1]))
out = csv.writer(sys.stdout, lineterminator="\n")
out.writerow(["lab", "model", "date", "arc_agi_3_standard", "arc_agi_3_provider_adapter"])
out.writerows(rows)
