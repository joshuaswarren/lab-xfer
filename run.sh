#!/bin/bash
set -u
cd /home/g17s/g17p-stage/audit
V=/home/g17s/venv-run/bin/python
MODEL=SiddhJagani/Qwen3.8-2B-mlx-4Bit
OUT=/home/g17s/verify
LOG=/home/g17s/verify.log
verify() {
  local name="$1" env="$2"
  if [ -f "$OUT/$name/summary.json" ]; then echo "skip-vfy $name" >>"$LOG"; return; fi
  echo "=== VFY $name ($env) $(date +%H:%M:%S) ===" >>"$LOG"
  $V abba.py --model "$MODEL" --prompts prompts.jsonl --outdir "$OUT/$name" --pairs 4 --arm "base:" --arm "$name:$env" >>"$LOG" 2>&1
}
verify lm-32   "MLX_OMARCHY_LM_R2S32=1"
verify gw-lm32 "MLX_OMARCHY_GREEDY_WORD=1,MLX_OMARCHY_LM_R2S32=1"
echo "LM32_VERIFY_DONE" >>"$LOG"
