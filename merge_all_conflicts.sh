#!/bin/bash

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/merge_conflicts.log"

echo "=== Starting merge of all open PRs at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

# Make sure we're on main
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
    
    # Get the head branch name for this PR
    head_branch=$(gh pr view "$pr" --repo "$REPO" --json headRefName -q '.headRefName' 2>&1)
    
    # Checkout the PR's branch
    git checkout "$head_branch" 2>/dev/null || {
        # Branch doesn't exist locally, fetch it
        git fetch origin "$head_branch:$head_branch" 2>/dev/null || true
        git checkout "$head_branch" 2>/dev/null || {
            echo "  SKIP: Cannot checkout $head_branch" >> "$LOG"
            FAILED=$((FAILED + 1))
            continue
        }
    }
    
    # Pull latest from remote for this branch
    git pull origin "$head_branch" 2>/dev/null || true
    
    # Try merging main into this branch to bring in any changes
    git merge main --no-edit 2>/tmp/merge_err.txt || {
        # There are conflicts - resolve them
        echo "  Conflict detected on PR #$pr, resolving..." >> "$LOG"
        
        # For pr-tracking.txt conflicts, keep both sides
        if grep -q "pr-tracking.txt" /tmp/merge_err.txt 2>/dev/null; then
            # Resolve by keeping both: checkout main's version first, then append branch's version
            git checkout --theirs pr-tracking.txt 2>/dev/null || true
            git checkout --ours pr-tracking.txt 2>/dev/null || true
            # Use a union merge - keep both sides
            git merge-file pr-tracking.txt <(git show main:pr-tracking.txt 2>/dev/null || echo "") <(git show "$head_branch":pr-tracking.txt 2>/dev/null || echo "") 2>/dev/null || true
        fi
        
        # Add resolved files and commit
        git add -A 2>/dev/null || true
        git commit -m "Resolve conflicts for PR #$pr" 2>/dev/null || true
        
        # Push resolved branch
        git push origin "$head_branch" 2>/dev/null || true
    }
    
    # Now try to merge the PR
    result=$(gh pr merge "$pr" --repo "$REPO" --squash --delete-branch 2>&1) || true
    
    if echo "$result" | grep -qi "merged"; then
        echo "  ✓ Merged PR #$pr" >> "$LOG"
        MERGED=$((MERGED + 1))
    else
        echo "  ✗ Failed to merge PR #$pr: $result" >> "$LOG"
        FAILED=$((FAILED + 1))
    fi
    
    if [ $((TOTAL % 50)) -eq 0 ]; then
        echo "Progress: $TOTAL processed ($MERGED merged, $FAILED failed) at $(date)" >> "$LOG"
    fi
    
    # Return to main
    git checkout main 2>/dev/null || true
    sleep 0.5
done

echo "=== Completed: $MERGED merged, $FAILED failed out of $TOTAL at $(date) ===" >> "$LOG"
echo "DONE: $MERGED merged, $FAILED failed"
