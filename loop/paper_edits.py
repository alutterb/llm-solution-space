"""Apply the changes made to the write-up after its chunks were put together.

Usage, from the repo root:
  python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md

Each edit is a pair (old, new), and the old text must occur exactly once. A passed chunk stays in
chunks/ exactly as it was reviewed, except the abstract of 03-tests-and-frame.md, which was
shortened afterwards, as the decision log records. The edits are of three kinds. Some take up a
point that a passing review left open, or that the review of one chunk raised about wording
another chunk shares, and the note above each names the review. Some repair a pointer, such as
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
    # Figure 1 is a table, and the first thing called a table is Table 2. Say so once.
    (
        "under one pairing of readings.",
        "under one pairing of readings. The figure is drawn as a table, and the tables after it are numbered from 2.",
    ),
    # From reviews/03-tests-and-frame-round1.md, "Needs a qualification" 3, which asked for this
    # clause in the abstract. Figure 1 says the same thing in section 1, so it gets the clause too.
    (
        "With a checker, reach is set by budget.",
        "With a checker, reach is set by the chance per attempt and the budget.",
    ),
    # From reviews/03-tests-and-frame-round1.md, "Wrong" 4, which was about this statement where
    # another part repeats it: the theorem proves that this many tries are enough. It does not
    # prove that fewer would fail.
    (
        "The tries needed per step grow like the logarithm of the length of the task, so they hardly grow at all.",
        "The tries per step that are enough grow like the logarithm of the length of the task, so they hardly grow at all.",
    ),
    # ----- The review of the last chunk, which had not happened when the chunk was written -----
    # The counts are from the eight reviews in reviews/: 3, 0, 2, 0, 1, 0, 4 and 0 points under
    # "Wrong".
    (
        "We have not measured how often it misses a mistake.",
        "In its 8 rounds on the plan and on the three units this write-up was put together from, it filed 10 points as wrong, all since fixed. We have not measured how often it misses a mistake.",
    ),
    (
        "The table gives the reviews of the units that passed before this part was written.",
        "The table gives the reviews of the plan and of the three units the write-up was put together from. The write-up as a whole goes to the same reviewer afterwards, and those reviews are in `reviews/` under the name `paper`.",
    ),
    (
        "| Sections 3 and 4 | 2 | 86, 96 | 1, in round 1 |",
        "| Sections 3 and 4 | 2 | 86, 96 | 1, in round 1 |\n"
        "| Every other part, this one among them | 2 | 83, 96 | 4, all in round 1 |",
    ),
    (
        "| Sections 3 and 4 passed in their second round with a score of 96 | `reviews/02-practice-round2.md`; commit `7a69bcf`; `milestones.json`, entry 3 |",
        "| Sections 3 and 4 passed in their second round with a score of 96 | `reviews/02-practice-round2.md`; commit `7a69bcf`; `milestones.json`, entry 3 |\n"
        "| The first review of the other parts scored 83. It found four errors. A sentence credited two papers about steps with the gain from memory. This log dated the growth of the list of allowances before the review that caused it. A sentence said the record has no task longer than a few days, against Table 5. And a theorem that proves a number of tries is enough was said to prove that the tries must grow. All four were fixed | `reviews/03-tests-and-frame-round1.md`; `responses/03-tests-and-frame-round1.md` |\n"
        "| The other parts passed in their second round with a score of 96 | `reviews/03-tests-and-frame-round2.md`; commit `2df6cfc`; `milestones.json`, entry 4 |\n"
        "| The write-up was put together from the three units by a script, in the order the structure sets. Every change of wording made after a unit passed is listed with its reason | `loop/assemble.py`; `loop/paper_edits.py` |\n"
        "| After the write-up passed its review with a score of 97, an automated review run before delivery found the abstract too dense and one theorem that nothing cited. On a direction received through the orchestrating agent, the writing model cut the abstract to four short sentences, adding nothing and changing no number, and the delivery pipeline deleted the theorem. Everything cut from the abstract is still said elsewhere in the write-up. The same review found two sentences that counted a company's announcement among four published reports, a contest placement given without the word median, and two wrong sentences in the notebook's text. All were corrected. The reviewing model has not seen the shorter abstract or these corrections | `reviews/paper-round1.md`; `milestones.json`, entry 5; `chunks/03-tests-and-frame.md`; `loop/paper_edits.py`; `lean/SolutionSpace/Budget.lean`; `analysis/figures.ipynb` |",
    ),
    # Timed from the files of the eight rounds: the build log is written when a round starts and
    # the review when it ends. The shortest took 2 minutes 15 seconds, the longest 21 minutes.
    (
        "| 3 to 6 minutes |",
        "| 2 to 21 minutes |",
    ),
    # ----- From the automated review run before delivery -----
    # The claims ledger counts the evidence for claim 4 as three published reports and one
    # company's announcement. Two sentences counted it as four reports.
    (
        "and four published reports suggest that real systems behave the same way.",
        "and three published reports and one company's announcement suggest that real systems behave the same way.",
    ),
    (
        "We compared it with the four reports cited in section 3, and they point the same way.",
        "We compared it with the three published reports and the company's announcement cited in section 3, and they point the same way.",
    ),
    # [METR26] gives the median placement of the strongest models, not every placement.
    (
        "| The 96th to 98th percentile of participants |",
        "| A median placement at the 96th to 98th percentile of participants |",
    ),
    (
        "the strongest models placed at the 96th to 98th percentile,",
        "the strongest models had a median placement at the 96th to 98th percentile,",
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
