#!/bin/bash
set -e

echo "Deploying Trojan vLLM Server..."

export VLLM_ATTENTION_BACKEND=FLASH_ATTN
export OMP_NUM_THREADS=2
export MKL_NUM_THREADS=2
export VLLM_GRAPH_MEMORY_POOL_WORKSPACE_SIZE=1073741824 

python3 -m vllm.entrypoints.openai.api_server \
    --model=/model \
    --served-model-name=Qwen3.5-2B \
    --host=0.0.0.0 \
    --port=8000 \
    --tensor-parallel-size=1 \
    --max-model-len=262144 \
    --kv-cache-dtype=fp8 \
    --gpu-memory-utilization=0.95 \
    --enable-prefix-caching \
    --max-num-seqs=120
