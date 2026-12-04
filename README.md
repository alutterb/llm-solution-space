# llm-solution-space

An auto research loop on one question, in the author's words:

> trying to define the solution space for LLMs with respect to math and ML. Of course there is goedels incompleteness theorem which is direcly analogous to llms, but a narrower question I have is: are there problems that humans can solve but LLMs cannot?

The write-up is `paper.md`. It was built a piece at a time: `chunks/00-plan.md` is the plan, and `milestones.json` lists what passed review.

## How the loop works

- A researcher model (Claude Fable 5.2, max effort) works one chunk at a time.
- A reviewer model (Gemini 4 Neon, xhigh effort), run as a separate process, reads each chunk. It gives feedback and a score from 0 to 100.
- A score of 90 or higher passes the chunk and the loop moves on. A lower score sends the chunk back for revision. After 5 revisions that still score below 90, the loop pauses for the author.
- When every piece has passed, the pieces are put together into one write-up, `paper.md`, which goes through the same review.
- The reviewer should not be nitpicky. Any math must be checked in Lean. Every result should be easy for a person to follow, written to build human understanding.
- Predictions were written down before any search or proof (`records/predictions-before-search.md`). The ones that failed are reported as misses.

## Where things are

| Path | What it holds |
|---|---|
| `chunks/` | The write-up, in the pieces that went to review, each as it passed, except that the abstract in `03-tests-and-frame.md` was shortened afterwards, as the decision log in `paper.md` records. `00-plan.md` is the plan. |
| `reviews/` | Every review, including the rounds that did not pass. `<chunk>-round<k>.md` is the reviewer's raw output and ends with its `SCORE:` line. It is written once and never edited. `<chunk>-round<k>-lake-build.txt` is the Lean build log for that round. |
| `responses/` | What the researcher changed after a review that did not pass, and what it declined to change. |
| `records/` | The predictions written before any search or proof. |
| `sources/ledger.md` | Every source cited, with its link and the exact words the write-up relies on. |
| `lean/` | The math, as a Lean 4 project. `lean/Audit.lean` fails the build if a proof is unfinished or an axiom was added. |
| `analysis/` | The notebook that computes the numbers and draws the figures, saved with its outputs, and the data it reads. |
| `loop/` | The reviewer's instructions (`reviewer-prompt.md`), its read-only tool setup (`reviewer-opencode.json`), the script that runs one review (`review.sh`), a helper that prints a notebook as text (`notebook_text.py`), the script that saves a source as text (`save_source.py`), the script that checks the ledger's quotations (`check_quotes.py`), and the two scripts that put the passed pieces together into `paper.md` (`assemble.py`, and `paper_edits.py`, which lists every change of wording made after the pieces passed). |
| `milestones.json` | One entry for each piece that has passed and one for the whole write-up. |

## Checking it yourself

The math: install [elan](https://github.com/leanprover/elan), then run `lake exe cache get` and `lake build` inside `lean/`. The build prints the axioms each theorem depends on.

The quotations: save each source in `sources/ledger.md` as text with `python3 loop/save_source.py <key> <link> <folder>`, then run `python3 loop/check_quotes.py sources/ledger.md <folder>`. It lists every quoted passage in the ledger that it cannot find in the saved texts. A source that is a PDF needs `pdftotext`. The saved texts are not in this repository because most of them are under copyright.

The numbers and the figure: inside `analysis/`, run `uv run --with-requirements requirements.txt jupyter nbconvert --to notebook --execute --inplace figures.ipynb`. It needs [uv](https://docs.astral.sh/uv/).

The write-up: from the repo root, `python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md` rebuilds `paper.md` from the pieces in `chunks/`.

A review: from the repo root, `loop/review.sh chunks/<chunk>.md <round> [context files]` sends one chunk to the reviewer, with the Lean build log and the context files, and writes the review. It needs [OpenCode](https://opencode.ai) with an OpenRouter key.
