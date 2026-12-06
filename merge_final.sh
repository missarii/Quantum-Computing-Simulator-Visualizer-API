#!/bin/bash

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/merge_final.log"

echo "=== Starting final merge at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

git checkout main 2>/dev/null || git checkout -b main
git pull origin main 2>/dev/null || true

# Get all open PR numbers sorted ascending
pr_numbers=$(gh pr list --repo "$REPO" --state open --limit 1000 --json number -q '.[].number' 2>&1 | sort -n)

MERGED=0
FAILED=0
TOTAL=0

for pr in $pr_numbers; do
    TOTAL=$((TOTAL + 1))
    echo "Processing PR #$pr..." >> "$LOG"
    
    head_branch=$(gh pr view "$pr" --repo "$REPO" --json headRefName -q '.headRefName' 2>&1)
    
    # Checkout the PR's branch
    git checkout "$head_branch" 2>/dev/null || {
        git fetch origin "$head_branch:$head_branch" 2>/dev/null || true
        git checkout "$head_branch" 2>/dev/null || {
            echo "  SKIP: Cannot checkout $head_branch" >> "$LOG"
            FAILED=$((FAILED + 1))
            continue
        }
    }
    
    git pull origin "$head_branch" 2>/dev/null || true
    
    # Merge main into this branch, keeping both sides of conflicts
    git merge -X union main -m "Merge main into $head_branch" 2>/tmp/merge_err.txt || {
        echo "  Merge conflict on PR #$pr, attempting manual resolve..." >> "$LOG"
        # Resolve any remaining conflicts by taking union
        git checkout --theirs . 2>/dev/null || true
        git add -A 2>/dev/null || true
        git commit -m "Resolve conflicts for $head_branch" 2>/dev/null || true
    }
    
    # Push resolved branch
    git push origin "$head_branch" 2>/dev/null || true
    
    # Merge the PR
    result=$(gh pr merge "$pr" --repo "$REPO" --squash --delete-branch 2>&1) || true
    
    if echo "$result" | grep -qi "merged"; then
        echo "  ✓ Merged PR #$pr" >> "$LOG"
        MERGED=$((MERGED + 1))
    else
        echo "  ✗ Failed PR #$pr: $result" >> "$LOG"
        FAILED=$((FAILED + 1))
    fi
    
    if [ $((TOTAL % 50)) -eq 0 ]; then
        echo "Progress: $TOTAL processed ($MERGED merged, $FAILED failed) at $(date)" >> "$LOG"
    fi
    
    git checkout main 2>/dev/null || true
    sleep 0.5
done

echo "=== Completed: $MERGED merged, $FAILED failed out of $TOTAL at $(date) ===" >> "$LOG"
echo "DONE: $MERGED merged, $FAILED failed"
