#!/bin/bash

echo "Starting Catan Agent LLM Server on Port 8080..."

llama-server \
  --model ./models/blobs/gemma-4-12b-it-qat-q4_0.gguf \
  --host 0.0.0.0 \
  --port 8080 \
  --ctx-size 16384 \
  --n-gpu-layers 99 \
  --flash-attn auto \
  --threads 10 \
  --batch-size 2048 \
  --ubatch-size 2048 \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  --parallel 2 \
  --cont-batching