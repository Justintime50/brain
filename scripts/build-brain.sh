#!/bin/sh
# Build each bot's Always-on block from the delivery tags in BRAIN.md.
# Usage: scripts/build-brain.sh [-w]
#   (default) check every rule and tag, print each bot's block and diff TEAM.md
#   -w        also write the blocks into the TEAM.md descriptions
# Exits 1 when a rule or tag is broken or TEAM.md is out of date (dry run only).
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
tab=$(printf '\t')

# Each bot from the TEAM.md roster, as "name<TAB>slug<TAB>kind".
awk -F ' *\\| *' '
/^## / { in_roster = ($0 == "## Team structure") ; next }
in_roster && /^\| / && $2 != "Bot" && $2 !~ /^-+$/ {
    slug = tolower($2)
    gsub(/ /, "-", slug)
    print $2 "\t" slug "\t" tolower($3)
}
' "$team" >"$tmp/bots"

# Index lines as "name<TAB>tag". Errors: no tag or two, a name indexed twice.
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
    if (name in seen) {
        print "error: \"" name "\" is indexed twice" > "/dev/stderr"
        bad = 1
        next
    }
    seen[name] = 1
    tag = $0
    sub(/.*<!-- deliver: /, "", tag)
    sub(/ -->.*/, "", tag)
    print name "\t" tag > out
}
END { exit bad }
' "$brain" || errors=$((errors + 1))
touch "$tmp/tags"

# Always-on lines as "number<TAB>line", and every bold rule name in them as
# "name<TAB>number"; one line can carry several named rules.
awk -v lines="$tmp/lines" -v names="$tmp/principles" '
/^## / { in_always = ($0 == "## Always-on") ; next }
in_always && /^- \*\*/ {
    n++
    print n "\t" $0 > lines
    rest = $0
    while (match(rest, /\*\*[^*]+\*\*/)) {
        name = substr(rest, RSTART + 2, RLENGTH - 4)
        sub(/[.:,]$/, "", name)
        print name "\t" n > names
        rest = substr(rest, RSTART + RLENGTH)
    }
}
' "$brain"
touch "$tmp/lines" "$tmp/principles"

# Rules elsewhere in BRAIN.md: a bold name ending in a period or colon that
# leads a paragraph or bullet, outside the sections that hold no rules.
awk '
/^## / {
    h = substr($0, 4)
    skip = (h == "Contents" || h == "Core rules index" || h == "How rules reach bots" || h == "Always-on" || h == "Account-specific setup")
    next
}
!skip && /^(- )?\*\*[^*]+[.:]\*\*/ {
    name = $0
    sub(/^(- )?\*\*/, "", name)
    sub(/\*\*.*/, "", name)
    sub(/[.:]$/, "", name)
    print name
}
' "$brain" >"$tmp/body_rules"

# Every Always-on name and body rule needs an index line.
cut -f1 "$tmp/tags" >"$tmp/indexed"
cut -f1 "$tmp/principles" | while IFS= read -r name; do
    if ! grep -Fqx "$name" "$tmp/indexed"; then
        echo "error: Always-on rule \"$name\" has no index line" >&2
        echo x
    fi
done >"$tmp/missing"
while IFS= read -r name; do
    if ! grep -Fqx "$name" "$tmp/indexed"; then
        echo "error: rule \"$name\" in BRAIN.md has no index line" >&2
        echo x
    fi
done <"$tmp/body_rules" >>"$tmp/missing"
errors=$((errors + $(wc -l <"$tmp/missing")))

# Routine headings as slugs.
awk '
/^### / {
    s = tolower(substr($0, 5))
    gsub(/ /, "-", s)
    gsub(/[^a-z0-9-]/, "", s)
    print s
}
' "$routines" >"$tmp/routines"

# Check every tag's target and audience.
while IFS="$tab" read -r name tag; do
    kind=${tag%%:*}
    target=${tag#*:}
    case "$kind" in
    always)
        if ! cut -f1 "$tmp/principles" | grep -Fqx "$name"; then
            echo "error: \"$name\" is tagged always but has no line in Always-on" >&2
            errors=$((errors + 1))
        fi
        for token in $(echo "$target" | tr ',' ' '); do
            token=${token#-}
            if [ "$token" = all ] || [ "$token" = engineers ]; then
                continue
            fi
            if ! cut -f2 "$tmp/bots" | grep -Fqx "$token"; then
                echo "error: \"$name\" has an unknown audience: $token" >&2
                errors=$((errors + 1))
            fi
        done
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
        elif ! awk -v want="$target" '
            /^##/ {
                s = tolower($0)
                sub(/^#+ /, "", s)
                gsub(/ /, "-", s)
                gsub(/[^a-z0-9-]/, "", s)
                on = (s == want)
                next
            }
            on
            ' "$routines" | grep -Fq "$name"; then
            echo "error: \"$name\" isn't named in the $target routine" >&2
            errors=$((errors + 1))
        fi
        ;;
    *)
        echo "error: \"$name\" has an unknown tag: $tag" >&2
        errors=$((errors + 1))
        ;;
    esac
done <"$tmp/tags"

# Names that share an Always-on line must share one tag.
awk -F '\t' '
FNR == NR { tag[$1] = $2 ; next }
($1 in tag) {
    if (($2 in first) && tag[$1] != first[$2]) {
        print "error: \"" $1 "\" shares Always-on line " $2 " but has a different tag" > "/dev/stderr"
        bad = 1
    }
    if (!($2 in first)) first[$2] = tag[$1]
}
END { exit bad }
' "$tmp/tags" "$tmp/principles" || errors=$((errors + 1))

# Each bot's block, in Always-on order, into blocks/<slug>.
mkdir "$tmp/blocks"
while IFS="$tab" read -r bot slug kind; do
    awk -F '\t' -v slug="$slug" -v kind="$kind" '
    FILENAME == ARGV[1] { tag[$1] = $2 ; next }
    FILENAME == ARGV[2] {
        if (($1 in tag) && !($2 in ltag)) ltag[$2] = tag[$1]
        next
    }
    {
        t = ltag[$1]
        if (t !~ /^always:/) next
        n = split(substr(t, 8), parts, ",")
        keep = 0
        for (i = 1; i <= n; i++) {
            p = parts[i]
            neg = (substr(p, 1, 1) == "-")
            if (neg) p = substr(p, 2)
            hit = (p == "all" || p == slug || (p == "engineers" && kind == "engineer"))
            if (hit && neg) { keep = 0 ; break }
            if (hit) keep = 1
        }
        if (keep) {
            line = $0
            sub(/^[0-9]+\t/, "", line)
            print line
        }
    }
    ' "$tmp/tags" "$tmp/principles" "$tmp/lines" >"$tmp/blocks/$slug"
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
