"""Print a notebook as plain text: each cell's source and its text output.

Usage: python3 loop/notebook_text.py analysis/figures.ipynb

loop/review.sh uses this to put the notebook into the reviewer's message. The figures saved
inside the notebook are left out. They are most of the file's size, and the same figures are
separate files in analysis/figures/.
"""
import json
import sys

with open(sys.argv[1]) as f:
    notebook = json.load(f)

for number, cell in enumerate(notebook["cells"], start=1):
    print(f"--- cell {number} ({cell['cell_type']})")
    print("".join(cell["source"]))
    for output in cell.get("outputs", []):
        # A printed line is under "text". A table or a figure is under "data".
        text = output.get("text") or output.get("data", {}).get("text/plain", [])
        if text:
            print("--- output")
            print("".join(text).rstrip())
