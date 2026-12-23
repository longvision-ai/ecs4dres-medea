#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Precompute the input projections, then evaluate one recurrent projection per step.
lookup=(0)
for ((step = 0; step < 30; step++)); do
  lookup+=(1)
done
lookup+=(2)

exec medea medea.yaml \
  arch/architecture_fp32.yaml \
  arch/components/*.yaml \
  arch/bypass.yaml \
  -d workloads/lstm_rul/ \
  -l "${lookup[@]}" \
  -o "${1:-outputs/lstm_rul/}"
