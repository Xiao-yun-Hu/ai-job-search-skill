#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_ROOT="${HOME}/.hermes/skills/ai-job-search"

mkdir -p "${TARGET_ROOT}"

cp "${SCRIPT_DIR}/SKILL.md" "${TARGET_ROOT}/SKILL.md"
cp "${SCRIPT_DIR}/policy.yaml" "${TARGET_ROOT}/policy.yaml"

cat <<EOF
Installed ai-job-search skill to:
  ${TARGET_ROOT}

Files:
  - SKILL.md
  - policy.yaml

Next steps:
  1. Start Chrome with remote debugging:
     open -a "Google Chrome" --args --remote-debugging-port=9222
  2. Open Hermes and load the skill.
EOF
