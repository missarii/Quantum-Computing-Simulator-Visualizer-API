#!/bin/bash
set -e

REPO="missarii/Quantum-Computing-Simulator-Visualizer-API"
LOG="/home/missari/Quantum Computing Simulator & Visualizer/pr_creation.log"
COUNTER=0

echo "=== Starting PR creation at $(date) ===" > "$LOG"

cd "/home/missari/Quantum Computing Simulator & Visualizer"

# Make sure we're on main and up to date
git checkout main 2>/dev/null || git checkout -b main
git pull origin main 2>/dev/null || true

# Create a tracking file for PR changes
echo "PR tracking file" > pr-tracking.txt
git add pr-tracking.txt
git commit -m "Add PR tracking file" 2>/dev/null || true
git push origin main 2>/dev/null || true

for i in $(seq 1 500); do
    branch="pr-$i"
    
    # Create and checkout branch
    git checkout -b "$branch" 2>/dev/null
    
    # Make a small change
    echo "PR #$i - $(date)" >> pr-tracking.txt
    
    # Commit
    git add pr-tracking.txt
    git commit -m "feat: add PR #$i changes" >/dev/null 2>&1
    
    # Push
    git push origin "$branch" >/dev/null 2>&1
    
    # Create PR
    gh pr create \
        --repo "$REPO" \
        --base main \
        --head "$branch" \
        --title "Pull Request #$i" \
        --body "Automated PR #$i for testing" \
        >> "$LOG" 2>&1
    
    # Small delay to avoid rate limiting
    sleep 1
    
    COUNTER=$((COUNTER + 1))
    
    if [ $((COUNTER % 50)) -eq 0 ]; then
        echo "Created $COUNTER PRs so far at $(date)" >> "$LOG"
    fi
    
    # Return to main for next iteration
    git checkout main >/dev/null 2>&1
done

echo "=== Completed creating $COUNTER PRs at $(date) ===" >> "$LOG"
echo "DONE: Created $COUNTER pull requests"
