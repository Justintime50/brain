#!/bin/sh
# Build each bot's Always-on block from the delivery tags in BRAIN.md.
# Usage: scripts/build-brain.sh [-w]
#   (default) check every tag, print each bot's block and diff TEAM.md
#   -w        also write the blocks into the TEAM.md descriptions
# Exits 1 when a tag is broken or TEAM.md is out of date (dry run only).
set -eu

write=0
while getopts "wh" opt; do
    case "$opt" in
    w) write=1 ;;
    *)
        echo "Usage: $0 [-w]"
        exit 2
        ;;
    esac
done

root=$(cd "$(dirname "$0")/.." && pwd)
brain="$root/BRAIN.md"
team="$root/TEAM.md"
routines="$root/ROUTINES.md"
skills="$root/.agents/skills"
max_lines=10
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
errors=0

# Index lines as "name<TAB>tag"; a line without exactly one tag is an error.
awk -v out="$tmp/tags" '
/^## / { in_index = ($0 == "## Core rules index") ; next }
in_index && /^- \[/ {
    name = $0
    sub(/^- \[/, "", name)
    sub(/\]\(.*/, "", name)
    n = gsub(/<!-- deliver: /, "&")
    if (n != 1) {
        print "error: \"" name "\" has " n " delivery tags" > "/dev/stderr"
        bad = 1
        next
    }
    tag = $0
    sub(/.*<!-- deliver: /, "", tag)
    sub(/ -->.*/, "", tag)
    print name "\t" tag > out
}
END { exit bad }
' "$brain" || errors=$((errors + 1))

# Principle lines from the Always-on section, as "name<TAB>line".
awk '
/^## / { in_always = ($0 == "## Always-on") ; next }
in_always && /^- \*\*/ {
    name = $0
    sub(/^- \*\*/, "", name)
    sub(/\*\*.*/, "", name)
    sub(/[.:]$/, "", name)
    print name "\t" $0
}
' "$brain" >"$tmp/principles"

# Routine headings as slugs.
awk '
/^### / {
    s = tolower(substr($0, 5))
    gsub(/ /, "-", s)
    gsub(/[^a-z0-9-]/, "", s)
    print s
}
' "$routines" >"$tmp/routines"

# Check every tag's target.
tab=$(printf '\t')
while IFS="$tab" read -r name tag; do
    kind=${tag%%:*}
    target=${tag#*:}
    case "$kind" in
    always)
        if ! cut -f1 "$tmp/principles" | grep -Fqx "$name"; then
            echo "error: \"$name\" is tagged always but has no line in Always-on" >&2
            errors=$((errors + 1))
        fi
        ;;
    trigger)
        file="$skills/$target/SKILL.md"
        if [ ! -f "$file" ]; then
            echo "error: \"$name\" names a missing skill: $target" >&2
            errors=$((errors + 1))
        elif ! grep -Fq "$name" "$file"; then
            echo "error: \"$name\" isn't named in the $target skill" >&2
            errors=$((errors + 1))
        fi
        ;;
    routine)
        if ! grep -Fqx "$target" "$tmp/routines"; then
            echo "error: \"$name\" names a missing routine: $target" >&2
            errors=$((errors + 1))
        fi
        ;;
    *)
        echo "error: \"$name\" has an unknown tag: $tag" >&2
        errors=$((errors + 1))
        ;;
    esac
done <"$tmp/tags"

# Each bot from the TEAM.md roster, as "name<TAB>slug<TAB>kind".
awk -F ' *\\| *' '
/^## / { in_roster = ($0 == "## Team structure") ; next }
in_roster && /^\| / && $2 != "Bot" && $2 !~ /^-+$/ {
    slug = tolower($2)
    gsub(/ /, "-", slug)
    print $2 "\t" slug "\t" tolower($3)
}
' "$team" >"$tmp/bots"

# Each bot's block, in index order, into blocks/<slug>.
mkdir "$tmp/blocks"
while IFS="$tab" read -r bot slug kind; do
    awk -F '\t' -v slug="$slug" -v kind="$kind" '
    FNR == NR { line[$1] = $2 ; next }
    $2 ~ /^always:/ {
        aud = substr($2, 8)
        n = split(aud, parts, ",")
        keep = 0
        for (i = 1; i <= n; i++) {
            p = parts[i]
            neg = (substr(p, 1, 1) == "-")
            if (neg) p = substr(p, 2)
            hit = (p == "all" || p == slug || (p == "engineers" && kind == "engineer"))
            if (hit && neg) { keep = 0 ; break }
            if (hit) keep = 1
        }
        if (keep) print line[$1]
    }
    ' "$tmp/principles" "$tmp/tags" >"$tmp/blocks/$slug"
    count=$(wc -l <"$tmp/blocks/$slug" | tr -d ' ')
    echo "$bot: $count lines"
    if [ "$count" -gt "$max_lines" ]; then
        echo "warning: $bot has $count always-on lines (cap $max_lines)" >&2
    fi
done <"$tmp/bots"

# Splice each block into its TEAM.md description, after the first paragraph,
# replacing any existing block (it ends at the next blank line).
awk -v dir="$tmp/blocks" '
function flush_block(   f, l) {
    f = dir "/" slug
    print ""
    print "Always-on:"
    while ((getline l < f) > 0) print l
    close(f)
}
/^#### / {
    slug = tolower(substr($0, 6))
    gsub(/ /, "-", slug)
    state = "heading"
    print
    next
}
state == "heading" && $0 == "```text" { state = "first" ; print ; next }
state == "first" && $0 == "```" {
    flush_block()
    state = ""
    print
    next
}
state == "first" && $0 == "" {
    flush_block()
    state = "after"
    next
}
state == "after" && $0 == "Always-on:" { state = "skip" ; next }
state == "after" {
    state = ""
    print ""
    print
    next
}
state == "skip" && $0 == "```" { state = "" ; print ; next }
state == "skip" && $0 == "" { state = "" ; print ; next }
state == "skip" { next }
{ print }
' "$team" >"$tmp/TEAM.md"

echo
for f in "$tmp"/blocks/*; do
    echo "== $(basename "$f")"
    cat "$f"
done
echo

stale=0
if ! diff -u "$team" "$tmp/TEAM.md" >"$tmp/diff"; then
    stale=1
fi
if [ "$errors" -gt 0 ]; then
    echo "$errors tag error(s); TEAM.md not written" >&2
    exit 1
fi
if [ "$stale" -eq 0 ]; then
    echo "TEAM.md is current"
    exit 0
fi
if [ "$write" -eq 1 ]; then
    cp "$tmp/TEAM.md" "$team"
    echo "TEAM.md updated"
    exit 0
fi
cat "$tmp/diff"
echo "TEAM.md is out of date; run with -w to write it" >&2
exit 1
