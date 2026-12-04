"""Put the passed chunks together in the claim-first order.

Usage, from the repo root:
  python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md

The structure has twelve parts in a fixed order, with a Methods part after part 4
(chunks/00-plan.md says which chunk holds which part). This script cuts each chunk at its
headings and puts the pieces where the structure wants them:

  parts 1 to 3    title, abstract, claims             chunks/03-tests-and-frame.md
  part 4          the finding, sections 1 to 4        chunks/01-principle.md, chunks/02-practice.md
  Methods                                             chunks/03-tests-and-frame.md
  part 5          predictions registered in advance   the last part of chunks/02-practice.md
  parts 6 to 12   tests, limits, what it explains,    chunks/03-tests-and-frame.md
                  decisions, standing prediction,
                  accountability, reproduction

No wording is changed here. Every change of wording is in loop/paper_edits.py.
"""
import pathlib
import re
import sys

chunks = pathlib.Path("chunks")


def pieces(name):
    """Split a chunk at its level-2 headings into {heading: body}."""
    _, *blocks = re.split(r"^## ", (chunks / name).read_text(), flags=re.M)
    found = {}
    for block in blocks:
        heading, _, body = block.partition("\n")
        found[heading.strip()] = body.strip()
    return found


def section(heading, body):
    """One numbered section of the finding, with its own headings moved one level down."""
    return f"### {heading}\n\n" + re.sub(r"^### ", "#### ", body, flags=re.M)


sections = {**pieces("01-principle.md"), **pieces("02-practice.md")}
frame = pieces("03-tests-and-frame.md")

title = re.search(r"^1\. \*\*(.+?)\*\*$", frame["Title"], flags=re.M).group(1)

# The last part of section 4 reports the predictions. The structure gives them a part of their own.
record_heading = "4. The record on 3 December 2026"
predictions_heading = "### The predictions made in advance, and how they came out\n"
record, _, predictions = sections[record_heading].partition(predictions_heading)
sections[record_heading] = record.strip()

text = "\n\n".join([
    "# " + title,
    frame["Byline"],
    "## Abstract\n\n" + frame["Abstract"],
    "## The claims\n\n" + frame["The claims"],
    "## The finding",
    *[section(heading, body) for heading, body in sections.items()],
    "## Methods\n\n" + frame["Methods"],
    "## Predictions registered in advance\n\n" + predictions.strip(),
    *[f"## {heading}\n\n" + frame[heading] for heading in [
        "Attempts to break it",
        "Where it fails",
        "What this explains and retires",
        "Decision log",
        "Standing prediction",
        "Accountability",
        "Reproduction",
    ]],
]).replace("](../analysis/figures/", "](analysis/figures/")

# The reference list: every [Key] cited in the text, in the order of the ledger.
cited = set(re.findall(r"\[([A-Za-z][A-Za-z0-9-]*)\]", text))
references = []
for line in pathlib.Path("sources/ledger.md").read_text().splitlines():
    entry = re.match(r"\*\*\[([^\]]+)\]\*\* (.*)", line)
    if entry and entry.group(1) in cited:
        references.append(f"- **[{entry.group(1)}]** {entry.group(2)}")
        cited.discard(entry.group(1))
if cited:
    sys.exit(f"cited but not in the ledger: {sorted(cited)}")

print(text)
print("\n## References\n")
print("The exact words relied on from each source are in `sources/ledger.md`.\n")
print("\n".join(references))
