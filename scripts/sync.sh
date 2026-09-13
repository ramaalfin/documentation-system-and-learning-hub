#!/bin/bash
# Git sync wrapper for Documentation System
# Usage: ./scripts/sync.sh [push|pull|status|log]

ACTION=${1:-status}
cd "$(dirname "$0")/.."

case $ACTION in
    push)
        git add -A
        if git diff --cached --quiet; then
            echo "No changes to commit."
            exit 0
        fi
        echo "Changes to commit:"
        git diff --cached --stat
        echo ""
        read -p "Commit message (or Enter for auto): " MSG
        if [ -z "$MSG" ]; then
            MSG="Update: $(date +%Y-%m-%d_%H:%M)"
        fi
        git commit -m "$MSG"
        git push
        echo "Pushed to remote."
        ;;
    pull)
        git pull --rebase
        echo "Pulled from remote."
        ;;
    status)
        echo "=== Git Status ==="
        git status
        echo ""
        echo "=== Recent Commits ==="
        git log --oneline -10
        echo ""
        echo "=== Remote Status ==="
        git fetch --quiet 2>/dev/null && echo "Remote: up to date" || echo "Remote: not configured"
        ;;
    log)
        echo "=== Commit History ==="
        git log --oneline -20
        ;;
    *)
        echo "Usage: $0 [push|pull|status|log]"
        echo ""
        echo "Commands:"
        echo "  push   - Stage, commit, and push changes"
        echo "  pull   - Pull latest changes from remote"
        echo "  status - Show current status"
        echo "  log    - Show recent commits"
        ;;
esac
