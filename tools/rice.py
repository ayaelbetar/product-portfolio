"""RICE score = Reach x Impact x Confidence / Effort. Prints the ranked table used in 03-prioritization-rice.md."""
import csv
import sys
from pathlib import Path

rows = list(csv.DictReader(open(Path(__file__).resolve().parent.parent / "rice.csv", encoding="utf-8")))
for r in rows:
    r["score"] = float(r["reach_per_quarter"]) * float(r["impact"]) * float(r["confidence"]) / float(r["effort_person_months"])
rows.sort(key=lambda r: r["score"], reverse=True)
out = sys.stdout
out.write("| Rank | Idea | Reach | Impact | Confidence | Effort (pm) | RICE |\n|---|---|---|---|---|---|---|\n")
for i, r in enumerate(rows, 1):
    out.write(f"| {i} | {r['idea']} | {int(r['reach_per_quarter']):,} | {r['impact']} | {float(r['confidence']):.0%} | {r['effort_person_months']} | {r['score']:,.0f} |\n")
