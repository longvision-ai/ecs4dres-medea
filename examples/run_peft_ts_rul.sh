#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Lookup indexes match the sorted YAML filenames.
lookup=(0)
for ((block = 0; block < 6; block++)); do
  lookup+=(1 1 1) # Query, key, value projections
  for ((head = 0; head < 8; head++)); do
    lookup+=(2 3) # Score and value products for one head
  done
  lookup+=(1 4 5) # Output projection and feed-forward layers
done
lookup+=(6)

exec medea medea.yaml \
  arch/architecture_fp32.yaml \
  arch/components/*.yaml \
  arch/bypass.yaml \
  -d workloads/peft_ts_rul/ \
  -l "${lookup[@]}" \
  -o "${1:-outputs/peft_ts_rul/}"
