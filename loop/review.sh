#!/bin/sh
# Send one chunk to the reviewer and save its review.
#
# Usage, from the repo root:
#   loop/review.sh <chunk.md> <round> [context files...]
#
# The reviewer is Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by
# OpenCode as the read-only agent in loop/reviewer-opencode.json (it can read, grep and
# glob, and run `lake build`; it cannot edit). It is given the instructions in
# loop/reviewer-prompt.md, then the chunk, this round's Lean build log and the context
# files, and nothing else. The review is written once to
# reviews/<chunk name>-round<round>.md and never edited.
#
# The contents of those files go into the message itself. The reviewer could open each one
# with its own tools, but every tool call sends the whole conversation again, so that costs
# several times as much. It keeps its tools for anything else it wants to check.
set -eu

chunk=$1
round=$2
shift 2
for file in "$chunk" "$@"; do
  [ -f "$file" ] || { echo "no such file: $file" >&2; exit 1; }
done
name="$(basename "$chunk" .md)-round$round"
out="reviews/$name.md"
log="reviews/$name-lake-build.txt"

if [ -e "$out" ]; then
  echo "$out already exists; a review is never overwritten" >&2
  exit 1
fi
mkdir -p reviews

# Put the Lean toolchain named in lean/lean-toolchain on PATH, so that
# `lake build --dir=lean` works from the repo root, for this script and for the reviewer.
PATH="$(dirname "$(cd lean && "$HOME/.elan/bin/elan" which lake)"):$PATH"
export PATH

# Everything saved goes through this: strip terminal colour codes, turn this machine's
# absolute paths into repo-relative ones, and drop the list of this machine's own tool rules
# that OpenCode prints when the reviewer tries a command it is not allowed to run.
clean() {
  sed -e 's/\x1b\[[0-9;]*m//g' -e "s|$PWD/||g" -e "s|$HOME|~|g" \
      -e 's/Here are some of the relevant rules \[.*\]/(rule list omitted)/'
}

# Record the Lean build as it stands for this round.
lake build --dir=lean 2>&1 | clean > "$log"

message="$(cat loop/reviewer-prompt.md)

Chunk to review: $chunk
Review round: $round
Lean build log for this round: $log
Context files: $*"

# Print one file under a line that names its path.
show() {
  case "$1" in
    *.ipynb)
      echo "===== $1 (its cells and their text outputs; the figures saved inside it are left out) ====="
      python3 loop/notebook_text.py "$1" ;;
    *.png)
      echo "===== $1 (an image, not shown here; open it if you need to see it) =====" ;;
    *)
      echo "===== $1 ====="
      cat "$1" ;;
  esac
  echo
}

# Print the second part of the message: the chunk, the build log and the context files.
contents() {
  echo "The contents of the files named above follow, each under a line with its path, so you do"
  echo "not need to open them. The chunk has line numbers added. You can still open any other file."
  echo
  echo "===== $chunk (with line numbers) ====="
  nl -ba -w1 -s': ' "$chunk"
  echo
  for file in "$log" "$@"; do
    show "$file"
  done
}

# `opencode run` adds what it reads on stdin to the end of the message, so the instructions come
# first and the files after them. A message this long does not fit on a command line.
# The session is given a title. Without one, OpenCode sends the whole message to a second, smaller
# model as well, to ask it for a title. That request is still running when the review request
# arrives, and the reviewer's provider counts the two together against the account's credit.
# OpenCode caps a reply at 32,000 output tokens unless told otherwise, and the reviewer's thinking
# counts toward that. Twice it thought up to the cap and had no room left to write the review, so
# the cap is raised to the model's own limit.
raw=$(mktemp)
contents "$@" |
OPENCODE_DISABLE_CLAUDE_CODE=1 OPENCODE_DISABLE_EXTERNAL_SKILLS=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=65536 \
OPENCODE_CONFIG_CONTENT="$(cat loop/reviewer-opencode.json)" \
  opencode run --pure --agent reviewer --model openrouter/google/gemini-4-neon --variant xhigh \
  --title "Review of $chunk, round $round" "$message" \
  2>&1 | clean > "$raw"

# Keep the output as a review only if the reviewer finished with a score.
if ! grep -q '^SCORE:' "$raw"; then
  echo "no SCORE line; the raw output is in $raw" >&2
  exit 1
fi
mv "$raw" "$out"
grep '^SCORE:' "$out" | tail -n 1
