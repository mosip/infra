#!/usr/bin/env bash
#
# install-ansible-collections.sh - Install the collections in
# ansible/requirements.yml, retrying when Ansible Galaxy has a hiccup.
#
# galaxy.ansible.com sometimes returns an incomplete version list, which
# ansible-galaxy caches and then rejects ("Missing expected 'results' in
# ansible-galaxy cache"). --no-cache skips that response cache, and a short
# retry covers the remaining transient server errors.
#
# Usage: install-ansible-collections.sh [requirements-file]

set -euo pipefail

REQUIREMENTS="${1:-ansible/requirements.yml}"
ATTEMPTS=3
DELAY=15

for attempt in $(seq 1 "$ATTEMPTS"); do
  if ansible-galaxy collection install -r "$REQUIREMENTS" --no-cache; then
    exit 0
  fi
  if [[ "$attempt" -lt "$ATTEMPTS" ]]; then
    echo "::warning::ansible-galaxy collection install failed (attempt ${attempt}/${ATTEMPTS}); retrying in ${DELAY}s"
    sleep "$DELAY"
  fi
done

echo "::error::ansible-galaxy collection install failed after ${ATTEMPTS} attempts"
exit 1
