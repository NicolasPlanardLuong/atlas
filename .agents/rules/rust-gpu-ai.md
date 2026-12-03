---
description: Rules for AMD RX 7600 Vulkan compute and 8GB VRAM AI swarm orchestration
globs: ["crates/amdgpu-*/**", "crates/llm-*/**", "crates/swarm-*/**", "crates/atlas-mcp/**"]
---
- Target Vulkan (Mesa RADV) via `llama-server` HTTP API or Vulkan/WGSL compute; do NOT depend on ROCm or CUDA.
- Respect the 8 GB VRAM ceiling on Navi 33: share a single `llama-server` instance with parallel slots or keep total resident weights < 6.5 GB.
