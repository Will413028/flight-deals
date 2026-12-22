#!/bin/sh
# Every check this repo has; there is no hosted CI. Run by the pre-push hook: scripts/install-hooks.sh
set -eu
cd "$(git rev-parse --show-toplevel)"
uv lock --check
uv run ruff check .
uv run pytest -q
uv run flight-deals check-destinations
gitleaks git --no-banner .
osv-scanner scan --lockfile=uv.lock
