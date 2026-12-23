#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Reuse the same workload shape for the two distinct 128-to-128 projections.
lookup=(0 1 1 2)
for ((step = 0; step < 30; step++)); do
  lookup+=(3)
done
lookup+=(4 5 6)

exec medea medea.yaml \
  arch/architecture_fp32.yaml \
  arch/components/*.yaml \
  arch/bypass.yaml \
  -d workloads/mlp_lstm_mlp_rul/ \
  -l "${lookup[@]}" \
  -o "${1:-outputs/mlp_lstm_mlp_rul/}"
