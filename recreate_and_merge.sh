#!/bin/bash
set -e

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/recreate_merge.log"

echo "=== Starting at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

# Step 1: Close all open PRs
echo "Closing all open PRs..." >> "$LOG"
gh pr list --repo "$REPO" --state open --limit 1000 --json number -q '.[].number' 2>&1 | while read pr; do
    gh pr close "$pr" --repo "$REPO" >> "$LOG" 2>&1 || echo "Failed to close PR #$pr" >> "$LOG"
done

# Step 2: Delete all pr-* branches locally and remotely
echo "Deleting branches..." >> "$LOG"
for i in $(seq 1 500); do
    git branch -D "pr-$i" 2>/dev/null || true
    git push origin --delete "pr-$i" 2>/dev/null || true
done

# Step 3: Remove pr-tracking.txt since it was the source of conflicts
git checkout main 2>/dev/null || git checkout -b main
git pull origin main 2>/dev/null || true
rm -f pr-tracking.txt
git add -A
git commit -m "Remove tracking file" 2>/dev/null || true
git push origin main 2>/dev/null || true

# Step 4: Create 500 PRs, each modifying a unique file
echo "Creating 500 PRs with unique files..." >> "$LOG"
COUNTER=0
for i in $(seq 1 500); do
    branch="pr-$i"
    git checkout -b "$branch" 2>/dev/null
    
    # Create a unique file for this PR
    echo "PR #$i content - $(date)" > "pr-file-$i.txt"
    
    git add "pr-file-$i.txt"
    git commit -m "feat: add file for PR #$i" >/dev/null 2>&1
    
    git push origin "$branch" >/dev/null 2>&1
    
    gh pr create \
        --repo "$REPO" \
        --base main \
        --head "$branch" \
        --title "Pull Request #$i" \
        --body "Automated PR #$i with unique file" \
        >> "$LOG" 2>&1
    
    COUNTER=$((COUNTER + 1))
    if [ $((COUNTER % 50)) -eq 0 ]; then
        echo "Created $COUNTER PRs at $(date)" >> "$LOG"
    fi
    
    git checkout main >/dev/null 2>&1
    sleep 0.5
done

echo "=== Created $COUNTER PRs at $(date) ===" >> "$LOG"

# Step 5: Merge all PRs (now no conflicts since each touches unique file)
echo "Merging all PRs..." >> "$LOG"
pr_numbers=$(gh pr list --repo "$REPO" --state open --limit 1000 --json number -q '.[].number' 2>&1)
MERGED=0
FAILED=0

for pr in $pr_numbers; do
    result=$(gh pr merge "$pr" --repo "$REPO" --squash --delete-branch 2>&1) || true
    if echo "$result" | grep -q "merged"; then
        MERGED=$((MERGED + 1))
    else
        FAILED=$((FAILED + 1))
        echo "Failed to merge PR #$pr: $result" >> "$LOG"
    fi
    
    if [ $((MERGED + FAILED)) -eq 0 ]; then
        :
    fi
    
    if [ $(( (MERGED + FAILED) % 50 )) -eq 0 ]; then
        echo "Processed $((MERGED + FAILED)) PRs ($MERGED merged, $FAILED failed) at $(date)" >> "$LOG"
    fi
    
    sleep 0.5
done

echo "=== Completed: $MERGED merged, $FAILED failed at $(date) ===" >> "$LOG"
echo "DONE: $MERGED merged, $FAILED failed"
