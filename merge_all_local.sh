#!/bin/bash

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/merge_all_local.log"

echo "=== Starting local merge at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

git checkout main 2>/dev/null || git checkout -b main
git pull origin main 2>/dev/null || true

MERGED=0
FAILED=0
TOTAL=0

for i in $(seq 1 500); do
    branch="pr-$i"
    TOTAL=$((TOTAL + 1))
    echo "Merging $branch into main..." >> "$LOG"
    
    # Fetch the branch
    git fetch origin "$branch" 2>/dev/null || {
        echo "  SKIP: $branch not found on remote" >> "$LOG"
        FAILED=$((FAILED + 1))
        continue
    }
    
    # Merge the branch into main
    git merge "origin/$branch" --no-edit 2>/tmp/merge_err.txt || {
        echo "  Conflict on $branch, resolving..." >> "$LOG"
        
        # Resolve pr-tracking.txt conflict by keeping both sides
        if [ -f pr-tracking.txt ]; then
            # Get both versions
            git show :2:pr-tracking.txt > /tmp/ours.txt 2>/dev/null || true
            git show :3:pr-tracking.txt > /tmp/theirs.txt 2>/dev/null || true
            
            # Combine: ours first, then append unique lines from theirs
            cat /tmp/ours.txt > pr-tracking.txt 2>/dev/null || true
            grep -v "^PR tracking file$" /tmp/theirs.txt >> pr-tracking.txt 2>/dev/null || true
            
            git add pr-tracking.txt 2>/dev/null || true
        fi
        
        # Resolve any other conflicts by taking theirs (the PR branch)
        git checkout --theirs . 2>/dev/null || true
        git add -A 2>/dev/null || true
        
        git commit -m "Merge $branch into main (resolved conflicts)" 2>/dev/null || {
            echo "  Commit failed for $branch" >> "$LOG"
            FAILED=$((FAILED + 1))
            continue
        }
    }
    
    if [ $((TOTAL % 50)) -eq 0 ]; then
        echo "Progress: $TOTAL processed ($MERGED merged, $FAILED failed) at $(date)" >> "$LOG"
    fi
    
    MERGED=$((MERGED + 1))
done

# Push main
echo "Pushing main to GitHub..." >> "$LOG"
git push origin main 2>&1 >> "$LOG"

# Close all open PRs
echo "Closing all open PRs..." >> "$LOG"
gh pr list --repo "$REPO" --state open --limit 1000 --json number -q '.[].number' 2>&1 | while read pr; do
    gh pr close "$pr" --repo "$REPO" >> "$LOG" 2>&1 || echo "Failed to close PR #$pr" >> "$LOG"
done

echo "=== Completed: $MERGED merged, $FAILED failed out of $TOTAL at $(date) ===" >> "$LOG"
echo "DONE: $MERGED merged locally, main pushed, PRs closed"
