#!/usr/bin/env bash
set -euo pipefail
if [[ -f .env ]]; then export $(cat .env | xargs); fi
if [[ -z "${ACMOJ_TOKEN:-}" ]]; then echo "Missing ACMOJ_TOKEN"; exit 1; fi
if [[ -z "${GIT_REPO_URL:-}" ]]; then
  GIT_REPO_URL=$(git config --get remote.origin.url)
fi
PROB_ID=${1:-2609}
python3 submit_acmoj/acmoj_client.py --token "$ACMOJ_TOKEN" submit --problem-id "$PROB_ID" --language git --code-file <(echo "$GIT_REPO_URL")
