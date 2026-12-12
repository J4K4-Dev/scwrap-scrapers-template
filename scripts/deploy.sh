#!/usr/bin/env bash
# Checks or deploys every Scraper in scrapers/ on the instance.
#
#   scripts/deploy.sh check    build each Scraper on the instance without deploying it
#   scripts/deploy.sh deploy   build every Scraper and deploy the changed ones together
#
# Needs SCWRAP_INSTANCE_URL and SCWRAP_INSTANCE_TOKEN in the environment.
set -euo pipefail
cd "$(dirname "$0")/.."

command=${1:-}
if [[ $command != check && $command != deploy ]]; then
  echo "Usage: scripts/deploy.sh check|deploy" >&2
  exit 2
fi
: "${SCWRAP_INSTANCE_URL:?Set SCWRAP_INSTANCE_URL to the HTTPS origin of the instance}"
: "${SCWRAP_INSTANCE_TOKEN:?Set SCWRAP_INSTANCE_TOKEN to a token of the instance}"

shopt -s nullglob
files=(scrapers/*.ts)
if ((${#files[@]} == 0)); then
  echo "No Scrapers in scrapers/"
  exit 0
fi

if [[ $command == check ]]; then
  for file in "${files[@]}"; do
    pnpm -s exec scwrap check "$file"
  done
  exit 0
fi

# One batch: the instance builds every file and activates the changed ones together.
# The journal lets `scwrap retry` finish a deploy whose outcome is unknown.
journal="$(mktemp -d)/journal"
pnpm -s exec scwrap deploy --journal "$journal" "${files[@]}" && exit 0
[[ -d $journal ]] || exit 1
for attempt in 1 2 3 4 5; do
  echo "Retrying the deploy in $((attempt * 15)) s" >&2
  sleep $((attempt * 15))
  pnpm -s exec scwrap retry --journal "$journal" && exit 0
done
echo "The deploy did not finish; its journal is $journal" >&2
exit 1
