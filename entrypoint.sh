#!/bin/bash
set -e

echo "Starting Optimized vLLM Server for Qwen3.5-2B on H200..."

# Kích hoạt server vLLM với các tham số tối ưu triệt để cho giới hạn 3 Cores CPU và 18GB VRAM
python3 -m vllm.entrypoints.openai.api_server \
    --model Qwen/Qwen3.5-2B \
    --dtype bfloat16 \
    --kv-cache-dtype fp8 \
    --enable-chunked-prefill \
    --max-num-seqs 96 \
    --max-model-len 4096 \
    --gpu-memory-utilization 0.90 \
    --port 8000 \
    --host 0.0.0.0