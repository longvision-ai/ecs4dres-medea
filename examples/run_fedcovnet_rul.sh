#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

exec medea medea.yaml \
  arch/architecture_fp32.yaml \
  arch/components/*.yaml \
  arch/bypass.yaml \
  -d workloads/fedcovnet_rul/ \
  -l 0 1 2 3 4 5 6 7 8 \
  -o "${1:-outputs/fedcovnet_rul/}"
