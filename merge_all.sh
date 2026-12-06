#!/bin/bash
set -e

REPO_DIR="/home/missari/Quantum Computing Simulator & Visualizer"
cd "$REPO_DIR"

TARGET="master"
LOG_SUCCESS="merged_success.log"
LOG_SKIPPED="merged_skipped.log"
LOG_CONFLICT="merged_conflict.log"

> "$LOG_SUCCESS"
> "$LOG_SKIPPED"
> "$LOG_CONFLICT"

# Get list of branches not merged into master, excluding master itself
branches=$(git branch --no-merged "$TARGET" | grep -v '^\* master$' | sed 's/^[ *]*//')

count=0
total=$(echo "$branches" | grep -c . || true)

echo "Found $total unmerged branches to merge into $TARGET"

for branch in $branches; do
    count=$((count + 1))
    echo "[$count/$total] Attempting to merge: $branch"

    # Ensure we're on master and up to date
    git checkout "$TARGET" >/dev/null 2>&1

    # Try merge
    if git merge --no-ff "$branch" -m "Merge branch '$branch' into $TARGET" >/dev/null 2>&1; then
        echo "  OK: $branch"
        echo "$branch" >> "$LOG_SUCCESS"
    else
        echo "  CONFLICT/SKIP: $branch"
        git merge --abort >/dev/null 2>&1 || true
        echo "$branch" >> "$LOG_CONFLICT"
    fi
done

echo "=============================="
echo "Merge complete."
echo "Successful: $(wc -l < "$LOG_SUCCESS")"
echo "Conflicts/Skipped: $(wc -l < "$LOG_CONFLICT")"
echo "See $LOG_SUCCESS and $LOG_CONFLICT for details."