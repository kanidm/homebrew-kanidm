#!/usr/bin/env bash
set -euo pipefail

: "${PR_NUMBER:?}" "${PR_HEAD:?}"

# Don't queue a different revision or repeat a request that already succeeded.
pr=$(gh pr view "$PR_NUMBER" --json headRefOid,autoMergeRequest,state)
jq -e --arg head "$PR_HEAD" '.state == "OPEN" and .headRefOid == $head' <<<"$pr" >/dev/null
if jq -e '.autoMergeRequest != null' <<<"$pr" >/dev/null; then
    exit 0
fi

# A newly opened PR may take a moment to register its required checks.
for ((attempt = 1; attempt <= 12; attempt++)); do
    status=0
    checks=$(gh pr checks "$PR_NUMBER" --required --json name,bucket) || status=$?
    if { [[ "$status" == 0 ]] || [[ "$status" == 8 ]]; } &&
        jq -e 'map(.name) |
            index("Install Kanidm (Homebrew)") != null and
            index("dependency-review") != null' <<<"$checks" >/dev/null; then
        gh pr merge "$PR_NUMBER" --auto --squash --match-head-commit "$PR_HEAD"
        exit 0
    fi
    if ((attempt < 12)); then
        sleep 5
    fi
done

echo 'Refusing to enable auto-merge: both required checks were not confirmed.' >&2
exit 1
