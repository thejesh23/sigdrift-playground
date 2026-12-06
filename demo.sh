#!/usr/bin/env bash
# Walk through every sigdrift scenario in this repo.
#
#   source .venv/bin/activate   # with shop, sigdrift, sphinx and myst-parser installed
#   ./demo.sh                   # all scenarios
#   ./demo.sh 7                 # just scenario 7
#
# Scenarios 11-13 change files, so they run in a throwaway copy of the repo.
set -u
export PYTHONUNBUFFERED=1  # keep findings and the summary line in order
cd "$(dirname "$0")"
ONLY=${1:-}

show() {  # show <number> <title> <command...>
  local n=$1 title=$2; shift 2
  [ -n "$ONLY" ] && [ "$ONLY" != "$n" ] && return
  printf '\n\033[1m== %s. %s\033[0m\n$ %s\n' "$n" "$title" "$*"
  "$@" 2>&1
  printf '(exit status %s)\n' "$?"
}

show 0  "The real docs are clean"              sigdrift docs/
show 1  "Renamed parameter (SD001)"            sigdrift examples/01-renamed-parameter.rst
show 2  "Parameter that doesn't exist (SD003)" sigdrift examples/02-removed-parameter.rst
show 3  "Positional-only, default codes: quiet" sigdrift examples/03-positional-only.rst
show 3  "Positional-only with SD002 turned on" sigdrift examples/03-positional-only.rst --select SD001,SD002,SD003
show 4  "Correct docs"                         sigdrift examples/04-correct.rst
show 5  "Deliberate name, silenced in place"   sigdrift examples/05-deliberate-name.rst
show 5  "...or silenced from the command line" sigdrift examples/01-renamed-parameter.rst --ignore 'shop.total:items'
show 6  "MyST Markdown"                        sigdrift examples/06-myst-markdown.md
show 7  "Classes and methods"                  sigdrift examples/07-classes-and-methods.rst
show 8  "Things that look wrong but aren't"    sigdrift examples/08-no-false-alarms.rst
show 8  "...brackets checked on request"       sigdrift examples/08-no-false-alarms.rst --include-brackets
show 9  "Unresolved names, listed with -v"     sigdrift examples/09-unresolved.rst -v
show 9  "...a docs-only name, via an alias"    sigdrift examples/09-unresolved.rst --alias shop.Basket=shop.Cart
show 10 "JSON output, for scripts"             sigdrift examples/01-renamed-parameter.rst --format json
show 10 "GitHub annotation output, for CI"     sigdrift examples/01-renamed-parameter.rst --format github

SCRATCH=()
trap 'rm -rf "${SCRATCH[@]:-}"' EXIT
scratch() {  # a fresh copy of the repo to change, deleted on exit
  local d; d=$(mktemp -d)
  cp -R docs examples src pyproject.toml "$d"/
  echo "$d"
}

if [ -z "$ONLY" ] || [ "$ONLY" = 11 ]; then
  d=$(scratch); SCRATCH+=("$d")
  printf '\n\033[1m== 11. Adopting with a baseline\033[0m\n'
  (cd "$d" && set -x
   sigdrift examples/10-baseline --baseline baseline.json --update-baseline
   sigdrift examples/10-baseline --baseline baseline.json
   printf '\n.. function:: Cart.add(product, quantity=1)\n' >> examples/10-baseline/api.rst
   sigdrift examples/10-baseline --baseline baseline.json) 2>&1
  printf '(exit status %s: only the new mistake is reported)\n' "$?"
fi

if [ -z "$ONLY" ] || [ "$ONLY" = 12 ]; then
  d=$(scratch); SCRATCH+=("$d")
  printf '\n\033[1m== 12. A code change makes the docs wrong\033[0m\n'
  (cd "$d" && set -x
   sed -i.bak 's/def add(self, item, quantity=1)/def add(self, product, quantity=1)/' src/shop/__init__.py
   PYTHONPATH=src sigdrift docs/) 2>&1
  printf '(exit status %s: the docs still say "item")\n' "$?"
fi

if [ -z "$ONLY" ] || [ "$ONLY" = 13 ]; then
  d=$(scratch); SCRATCH+=("$d")
  printf '\n\033[1m== 13. Sphinx build with -W fails on drift\033[0m\n'
  (cd "$d" && set -x
   sed -i.bak 's/function:: apply_discount(price, percent)/function:: apply_discount(price, pct)/' docs/api.rst
   sphinx-build -q -W -b html docs _build) 2>&1 | sed -E 's#^[^ ]*/(docs/)#\1#'
  printf '(exit status %s: the build fails, as a broken link would)\n' "${PIPESTATUS[0]}"
fi
