#!/usr/bin/env bash
# The mechanics of the audit: the deterministic layer of its first pass.
# Prints one finding per line: CODE<TAB>file<TAB>detail (detail may be empty).
# A quiet script is a clean tree. Run from anywhere in the repository; --no-urls skips the network.
# Written for bash 3.2 (macOS): no mapfile, no associative arrays.
# Filenames are assumed free of spaces, as kebab-case names are.
# Its design is the spec "The audit script", in the repository of the method.

cd "$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "not a git repository" >&2; exit 1; }

DO_URLS=1
[ "$#" -gt 0 ] && [ "$1" = "--no-urls" ] && DO_URLS=0

TMP=$(mktemp -d) || exit 1
trap 'rm -rf "$TMP"' EXIT

emit() { printf '%s\t%s\t%s\n' "$1" "$2" "$3"; }
# The lines of stdin that no line of the named file holds; an empty file removes nothing.
not_in() { if [ -s "$1" ]; then grep -vxFf "$1"; else cat; fi; }
words() { tr '[:upper:]' '[:lower:]' | grep -oE '[a-z0-9]+' | sort -u; }

KEBAB='^[a-z0-9]+(-[a-z0-9]+)*$'
DATE='^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
TODAY=$(date +%Y-%m-%d)
# Ninety days ago, on either implementation of date.
CUTOFF=$(date -v-90d +%Y-%m-%d 2>/dev/null || date -d '90 days ago' +%Y-%m-%d 2>/dev/null)
# A fact ages from its settled date, and is old at a year.
FACT_CUTOFF=$(date -v-365d +%Y-%m-%d 2>/dev/null || date -d '365 days ago' +%Y-%m-%d 2>/dev/null)

# --- what the tree holds ---------------------------------------------------------

git ls-files > "$TMP/tracked"
grep -E '\.md$' "$TMP/tracked" > "$TMP/md"

kind() { grep -E "(^|/)$1/[^/]+\.md$" "$TMP/md"; }
kind facts         > "$TMP/facts"
kind decisions     > "$TMP/deci"
kind autodecisions > "$TMP/auto"
kind specs         > "$TMP/specs"
kind tasks         > "$TMP/tasks"
cat "$TMP/facts" "$TMP/deci" "$TMP/auto" > "$TMP/claims"
cat "$TMP/claims" "$TMP/specs" > "$TMP/cs"
grep -E '(^|/)(facts|decisions|autodecisions|specs|tasks)/.+/[^/]+\.md$' "$TMP/md" > "$TMP/nested"

# Every path a commit ever added, on any branch; renames count as an add and a delete.
git log --all --no-renames --format= --name-only --diff-filter=A | sort -u > "$TMP/added"

# What git has touched in the last ninety days: the age of tasks and open specs.
# A tracked file no commit has added yet is new, and so counts as touched.
# The difference is taken by grep and not by comm: git and sort do not agree on an order.
if [ -n "$CUTOFF" ]; then
  { git log --since="$CUTOFF" --format= --name-only; not_in "$TMP/added" < "$TMP/tracked"; } | sort -u > "$TMP/touched"
fi

# --- claims and specs: frontmatter, title, sections, age ------------------------------

# Splits a file into its frontmatter and its body, and says whether the frontmatter is closed.
split() {
  : > "$TMP/fm"; : > "$TMP/body"; : > "$TMP/flag"
  awk -v fm="$TMP/fm" -v body="$TMP/body" -v flag="$TMP/flag" '
    NR == 1 && $0 == "---" { infm = 1; next }
    infm && $0 == "---" { infm = 0; closed = 1; next }
    infm { print > fm; next }
    { print > body }
    END { print (closed ? 1 : 0) > flag }
  ' "$1"
}

while IFS= read -r f; do
  dir=$(basename "$(dirname "$f")")
  split "$f"
  if [ "$(cat "$TMP/flag")" = 1 ]; then
    grep -E '^[A-Za-z_][A-Za-z0-9_-]*:' "$TMP/fm" | sed 's/:.*//' | grep -vxE 'tags|settled' \
      | while IFS= read -r k; do emit frontmatter-extra-key "$f" "$k"; done
    tags=$(sed -n 's/^tags:[[:space:]]*//p' "$TMP/fm" | head -1)
    if [ -z "$tags" ] && ! grep -q '^tags:' "$TMP/fm"; then
      emit missing-tags "$f" ''
    else
      bad=$(printf '%s\n' "$tags" | sed 's/^[[:space:]]*\[//; s/\][[:space:]]*$//' | tr ',' '\n' \
            | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' | grep -v '^$' | grep -vE "$KEBAB" | paste -sd ' ' -)
      [ -n "$bad" ] && emit tags-format "$f" "$bad"
    fi
  else
    emit missing-frontmatter "$f" ''
  fi
  settled=$(sed -n 's/^settled:[[:space:]]*//p' "$TMP/fm" | head -1)

  # A spec is open while its questions list items; on acceptance they read "None.".
  openq=no
  if [ "$dir" = specs ]; then
    if ! grep -q '^## Open questions' "$TMP/body"; then
      emit missing-section "$f" 'Open questions'
    else
      q=$(awk '/^## Open questions/{s=1;next} /^## /{s=0} s' "$TMP/body" | grep -v '^[[:space:]]*$')
      if [ -z "$q" ]; then
        emit missing-section "$f" 'Open questions (empty)'
      elif ! printf '%s\n' "$q" | head -1 | grep -qiE '^none\.'; then
        openq=yes
      fi
    fi
  fi

  need_settled=yes
  [ "$dir" = specs ] && [ "$openq" = yes ] && need_settled=no
  if [ -z "$settled" ]; then
    [ "$need_settled" = yes ] && emit missing-settled "$f" ''
  elif ! printf '%s' "$settled" | grep -qE "$DATE" || [ "$settled" \> "$TODAY" ]; then
    emit settled-format "$f" "$settled"
  fi
  [ "$dir" = specs ] && [ "$openq" = yes ] && [ -n "$settled" ] && emit spec-settled-but-open "$f" "$settled"

  [ "$dir" = specs ] || grep -q '^## Rationale' "$TMP/body" || emit missing-section "$f" 'Rationale'
  case "$dir" in
    facts)                 grep -q '^## Evidence' "$TMP/body" || emit missing-section "$f" 'Evidence' ;;
    decisions|autodecisions) grep -q '^## Rejected alternatives' "$TMP/body" || emit missing-section "$f" 'Rejected alternatives' ;;
  esac
  grep -q '^Tags:' "$TMP/body" && emit legacy-tags-line "$f" ''

  h1=$(awk '/^# /{sub(/^# +/,""); print; exit}' "$TMP/body")
  if [ -z "$h1" ]; then
    emit missing-title "$f" ''
  else
    stem=$(basename "$f" .md)
    printf '%s\n' "$stem" | words > "$TMP/w1"
    printf '%s\n' "$h1" | words > "$TMP/w2"
    n=$(grep -c . "$TMP/w1"); m=$(comm -12 "$TMP/w1" "$TMP/w2" | grep -c .)
    [ "$m" -lt $(( (n + 1) / 2 )) ] && emit title-mismatch "$f" "$m/$n words: $stem"
  fi
  basename "$f" .md | grep -qE "$KEBAB" || emit filename-case "$f" ''

  # Age: a fact by its settled date, an open spec by its last touch.
  if [ -n "$CUTOFF" ]; then
    if [ "$dir" = facts ] && [ -n "$settled" ] && ! [ "$settled" \> "$FACT_CUTOFF" ]; then
      emit fact-stale "$f" "$settled"
    fi
    if [ "$dir" = specs ] && [ "$openq" = yes ] && [ -z "$settled" ] && ! grep -qxF "$f" "$TMP/touched"; then
      emit spec-stale "$f" ''
    fi
  fi
done < "$TMP/cs"

while IFS= read -r f; do emit nested-in-kind "$f" ''; done < "$TMP/nested"

# --- stray documents -----------------------------------------------------------------
# A tracked markdown file that is none of: a claim, a spec, a task, under a dot-directory,
# under code/, a constitution, a readme, a licence or a changelog. Everything else is the project's own.

not_in "$TMP/claims" < "$TMP/md" | not_in "$TMP/specs" | not_in "$TMP/tasks" | not_in "$TMP/nested" \
  | grep -vE '(^|/)\.[^/]+/' | grep -vE '(^|/)code/' \
  | grep -vE '(^|/)(AGENTS|CLAUDE|README|CHANGELOG|LICENSE)\.md$' \
  | while IFS= read -r f; do emit stray-document "$f" ''; done

# --- duplicates ------------------------------------------------------------------------
# Two live claims sharing a filename are one claim twice. A spec is named within its node
# only, so two nodes may each hold a spec of the same name.

dupes() { sed 's|.*/||' "$1" | sort | uniq -d; }
while IFS= read -r n; do
  where=$(grep -E "(^|/)$n\$" "$TMP/claims" | paste -sd ',' -)
  printf '%s\n' "$where" | tr ',' '\n' | while IFS= read -r f; do emit duplicate-claim-name "$f" "$where"; done
done < <(dupes "$TMP/claims")
while IFS= read -r n; do
  where=$(grep -E "(^|/)$n\$" "$TMP/tasks" | paste -sd ',' -)
  printf '%s\n' "$where" | tr ',' '\n' | while IFS= read -r f; do emit duplicate-task "$f" "$where"; done
done < <(dupes "$TMP/tasks")

# --- the task graph -----------------------------------------------------------------------
# A token is fine when it names a live task, or one git history shows was added — a closed
# prerequisite. A line that is not a clean list of slugs is prose, reported once.

grep -E '\.md$' "$TMP/added" | sed 's|.*/||; s|\.md$||' | sort -u > "$TMP/ever"
sed 's|.*/||; s|\.md$||' "$TMP/tasks" | sort -u > "$TMP/task_stems"

while IFS= read -r t; do
  deps=$(awk '/^Depends:/{sub(/^Depends:[[:space:]]*/,""); print; exit}' "$t")
  [ -n "$deps" ] || continue
  line=$(printf '%s' "$deps" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
  case "$line" in
    -|--|—|–) emit depends-legacy "$t" "no dependencies written as a dash"; continue ;;
  esac
  printf '%s\n' "$line" | tr ',\t' '  ' | tr ' ' '\n' | grep -v '^$' > "$TMP/tokens"
  if grep -qvE "$KEBAB" "$TMP/tokens"; then
    emit depends-prose "$t" "$line"
    continue
  fi
  while IFS= read -r tok; do
    if grep -qxF "$tok" "$TMP/task_stems"; then
      :
    elif grep -qxF "$tok" "$TMP/ever"; then
      :
    else
      emit depends-unknown "$t" "$tok"
    fi
  done < "$TMP/tokens"
done < "$TMP/tasks"

if [ -n "$CUTOFF" ]; then
  not_in "$TMP/touched" < "$TMP/tasks" | while IFS= read -r t; do emit task-stale "$t" ''; done
fi

# --- markdown links --------------------------------------------------------------------------

while IFS= read -r f; do
  d=$(dirname "$f")
  grep -oE '\]\([^)]+\)' "$f" 2>/dev/null | sort -u | sed -e 's/^](//' -e 's/)$//' \
    | grep -vE '^(https?:|mailto:|#)' | grep -E '\.md($|#)' \
    | while IFS= read -r link; do
        target=${link%%#*}
        [ -n "$target" ] || continue
        [ -e "$d/$target" ] || emit broken-md-link "$f" "$link"
      done
done < "$TMP/md"

# --- URL liveness (claims and specs) ----------------------------------------------------------

if [ "$DO_URLS" -eq 1 ]; then
  URLPAT='https?://[^ )<>"`{}]+'
  # Asked as a browser asks: some sites refuse a client that is not one. Code is quoted and not asserted,
  # so a fenced block and a span between backticks are dropped before a URL is looked for.
  UA='Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15'
  while IFS= read -r f; do
    awk '/^[[:space:]]*(```|~~~)/{c = !c; next} !c' "$f" | sed 's/`[^`]*`//g' \
      | grep -oE "$URLPAT" | sed -E 's/[).,;:]+$//' | sort -u \
      | while IFS= read -r u; do
code=$(curl -sS -A "$UA" -o /dev/null -w '%{http_code}' --max-time 15 -L "$u" 2>/dev/null)
          [ -n "$code" ] || code=000
          case "$code" in
            2??|3??) ;;
            4??) emit dead-url "$f" "$code $u" ;;
            *)   emit url-unreachable "$f" "$code $u" ;;
          esac
          sleep 0.2
        done
  done < "$TMP/cs"
fi

# --- the projection ----------------------------------------------------------------------------
# A produced skill is a skill folder holding a file named decisions-projected.md, beside its SKILL.md.
# A listed slug must be a decision or an autodecision; once one produced skill exists, every decision must be listed.
# A skill the lock file of the installer names is an installed copy of the method, no projection of this repository.

grep -E '^\.agents/skills/([^/]+/)*decisions-projected\.md$' "$TMP/md" > "$TMP/produced"
if grep -qxF 'skills-lock.json' "$TMP/tracked"; then
  sed -n '/"skills": {/,/^  }/p' skills-lock.json | grep -oE '^    "[^"]+"' | tr -d ' "' > "$TMP/installed"
  while IFS= read -r i; do
    grep -vE "^\.agents/skills/$i/decisions-projected\.md$" "$TMP/produced" > "$TMP/kept" || true
    mv "$TMP/kept" "$TMP/produced"
  done < "$TMP/installed"
fi
: > "$TMP/citelines"
while IFS= read -r s; do
  grep -oE '[a-z0-9]+(-[a-z0-9]+)*' "$s" | while IFS= read -r slug; do emit "$s" "$slug" ''; done
done < "$TMP/produced" > "$TMP/citelines"

cut -f2 "$TMP/citelines" | sort -u > "$TMP/cited"
sed 's|.*/||; s|\.md$||' "$TMP/deci" "$TMP/auto" | grep -v '^$' | sort -u > "$TMP/dstems"

while IFS=$'\t' read -r s slug; do
  grep -qxF "$slug" "$TMP/dstems" || emit citation-unknown "$s" "$slug"
done < "$TMP/citelines"
if [ -s "$TMP/produced" ]; then
  not_in "$TMP/cited" < "$TMP/dstems" | while IFS= read -r d; do emit decision-uncited "$d" ''; done
fi

exit 0
