#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Precompute layer 1's input projection across the window.
lookup=(0)
for ((step = 0; step < 30; step++)); do
  # Layer 1's recurrent projection, then both projections for layers 2-4.
  lookup+=(1)
  for ((layer = 2; layer <= 4; layer++)); do
    lookup+=(1 1)
  done
done
lookup+=(2 2 2 2 3)

exec medea medea.yaml \
  arch/architecture_fp32.yaml \
  arch/components/*.yaml \
  arch/bypass.yaml \
  -d workloads/lstm_v2_rul/ \
  -l "${lookup[@]}" \
  -o "${1:-outputs/lstm_v2_rul/}"
