#!/usr/bin/env bash
set -euo pipefail
test -e 'docs/release-manifest.json' && test -e 'docs/acceptance.md' && test -e 'docs/incident-drill.md' && test -e 'docs/runbook.md' && test -e 'tests/e2e/'
test -f README.md
! rg -n -i '(api[_-]?key|secret|password|token)' --glob '!public-tests/check.sh' .
echo PUBLIC_OK

