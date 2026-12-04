"""Apply the changes made to the write-up after its chunks were put together.

Usage, from the repo root:
  python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md

Each edit is a pair (old, new), and the old text must occur exactly once. A passed chunk stays in
chunks/ exactly as it was reviewed. The edits are of three kinds. Some take up a point that a
passing review left open, and the note above each names the review. Some repair a pointer, such as
"the next part", that no longer points at the right place. The rest fill in a fact that was not
known when the chunk was written, such as the chunk's own review rounds.
"""
import re
import sys

EDITS = [
    # From reviews/01-principle-round2.md, "Needs a qualification" 1: a circuit class needs a bound
    # on the number of gates as well as on depth.
    (
        "circuits of AND, OR and NOT gates whose depth stays fixed however long the input is",
        "circuits of polynomially many AND, OR and NOT gates whose depth stays fixed however long the input is",
    ),
    (
        "which are again circuits of fixed depth, with gates that fire when enough of their inputs are on",
        "which are again circuits of fixed depth and polynomially many gates, where a gate fires when enough of its inputs are on",
    ),
    # From reviews/02-practice-round2.md, "Needs a qualification" 1: the theorem bounds an average
    # of chances, and the share solved in one run can land above it by luck.
    (
        "and the share of problems solved is then at most what the formula for one problem gives for the average chance (`pooled_coverage_le`).",
        "and the expected share of problems solved is then at most what the formula for one problem gives for the average chance (`pooled_coverage_le`).",
    ),
    (
        "and a hundred attempts at each solve 43% of them where the formula for the average says 63%",
        "and a hundred attempts at each solve 43% of them on average where the formula for the average says 63%",
    ),
    # The predictions now have a part of their own, after the methods.
    (
        "Two of our own predictions about it were wrong, as the next part reports,",
        "Two of our own predictions about it were wrong, as the part on predictions reports,",
    ),
]

text = sys.stdin.read()
for old, new in EDITS:
    count = text.count(old)
    if count != 1:
        sys.exit(f"expected one match, found {count}: {old[:70]}")
    text = text.replace(old, new)

# An edit may cite a source. Its key has to be in the reference list that assemble.py built.
body, _, references = text.partition("\n## References\n")
listed = set(re.findall(r"\*\*\[([^\]]+)\]\*\*", references))
missing = sorted(set(re.findall(r"\[([A-Za-z][A-Za-z0-9-]*)\]", body)) - listed)
if missing:
    sys.exit(f"cited but not in the reference list: {missing}")

sys.stdout.write(text)
