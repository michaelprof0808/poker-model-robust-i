#!/usr/bin/env bash
set -euo pipefail
cd /opt/poker-model-robust-i
export PYTHONPATH=/opt/poker-model-robust-i
export POKER44_MODEL_PATH=${POKER44_MODEL_PATH:-/opt/poker-model-robust-i/models/poker-model-robust-i.joblib}
# HSP guard: native trained remap was selected for low FPR; keep batch-rank OFF unless emergency live FPR penalty appears.
export POKER44_BATCH_RANK=${POKER44_BATCH_RANK:-0}
export POKER44_BATCH_RANK_TARGET_FRACTION=${POKER44_BATCH_RANK_TARGET_FRACTION:-0.08}
export POKER44_BATCH_RANK_SPAN=${POKER44_BATCH_RANK_SPAN:-0.80}
export POKER44_MODEL_NAME=${POKER44_MODEL_NAME:-poker-model-robust-i}
export POKER44_MODEL_VERSION=${POKER44_MODEL_VERSION:-4.1-c}
export POKER44_MODEL_REPO_URL=${POKER44_MODEL_REPO_URL:-https://github.com/michaelprof0808/poker-model-robust-i}
export POKER44_MODEL_REPO_COMMIT=${POKER44_MODEL_REPO_COMMIT:-$(git -C /opt/poker-model-robust-i rev-parse HEAD 2>/dev/null || true)}
export POKER44_MODEL_ARTIFACT_SHA256=${POKER44_MODEL_ARTIFACT_SHA256:-fc16c463d308913a798d4200e66cb21ef7a2acfcd5db83a3cceb0f6af6ae50b4}
exec /opt/poker-model-robust-i/.venv/bin/python neurons/miner.py --netuid 126 --wallet.name poker --wallet.hotkey sn126_3 --subtensor.network finney --neuron.name poker-model-robust-i --axon.port 8197 --blacklist.force_validator_permit
