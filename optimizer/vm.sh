#!/usr/bin/env bash
# Ejecuta el cribado (fase 1) en una VM con muchos núcleos (Azure/AWS, Ubuntu 22.04+).
# Es reanudable: copia results/screen/done.txt y raw.jsonl del repo/otra máquina y sigue.
#   git clone https://github.com/artyq3-debug/poe2 && cd poe2 && ./optimizer/vm.sh
# Con 32 vCPU el cribado completo (~2.900 trabajos × ~15 s) tarda ~25 min.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v gcc >/dev/null || { sudo apt-get update -qq && sudo apt-get install -y -qq build-essential git python3; }
./setup.sh
if [ -f results/screen/raw.jsonl.gz ] && [ ! -f results/screen/raw.jsonl ]; then
  gunzip -k results/screen/raw.jsonl.gz
fi
python3 -m optimizer.screen --jobs "$(nproc)" "$@"
python3 -m optimizer.screen_report
