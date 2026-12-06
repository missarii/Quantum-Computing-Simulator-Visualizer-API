#!/bin/bash
set -e

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/pr_merge.log"
COUNTER=0

echo "=== Starting PR merge at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

# Get all open PR numbers
pr_numbers=$(gh pr list --repo "$REPO" --state open --limit 1000 --json number -q '.[].number' 2>&1)

echo "Found $(echo "$pr_numbers" | wc -l) open PRs to merge" >> "$LOG"

for pr in $pr_numbers; do
    echo "Merging PR #$pr..." >> "$LOG"
    
    # Merge the PR (squash merge)
    gh pr merge "$pr" --repo "$REPO" --squash --delete-branch --auto 2>&1 >> "$LOG" || {
        echo "WARNING: Failed to merge PR #$pr" >> "$LOG"
    }
    
    COUNTER=$((COUNTER + 1))
    
    if [ $((COUNTER % 50)) -eq 0 ]; then
        echo "Merged $COUNTER PRs so far at $(date)" >> "$LOG"
    fi
    
    # Small delay to avoid rate limiting
    sleep 1
done

echo "=== Completed merging $COUNTER PRs at $(date) ===" >> "$LOG"
echo "DONE: Merged $COUNTER pull requests"
