# Atlas Architecture & Responsibility Catalog

## Strategic Role
1. **Freelance & Systems Reference:** Clean, modular Rust building blocks with verified tests and `riscv64`/RDNA3 benchmarks.
2. **Local Swarm ("Heavy Hammer" for `agy`):** An MCP server running on `titan` backed by `llama-server` (Vulkan RADV on RX 7600, 8GB VRAM) that executes iterative code generation, compile-test repair loops, benchmark runs, and local Atlas retrieval on behalf of `agy`.

## Design Principles
- **Single Responsibility per Crate:** Crates are scoped by capability, not broad umbrella themes.
- **Dependency Hygiene:** Keep dependency trees shallow. Favor `std` for networking, synchronization, parsing, and IPC where external crates add bloat without measurable gain.

## Active Crates (Seed Phase)
*(Expand this list as new domains are initialized)*

- `crates/llm-client`: Async/blocking HTTP client for local `llama-server` (OpenAI-compatible & native endpoints), slot management, and structured JSON output parsing.
- `crates/swarm-orchestrator`: Multi-role local agent loop (planner, coder, deterministic `cargo check`/`nextest` verifier, benchmarker) operating within the 8GB VRAM budget.
- `crates/atlas-mcp`: Stdio/TCP Model Context Protocol (MCP) server exposing the local swarm and Atlas retrieval tools to `agy`.

## Planned Domain Taxonomy (Initialize on Demand)
- **Foundations:** `patterns-core` (typestate, zero-copy views, typed error patterns), `concurrency-primitives` (lock-free structures, cluster-aware worker pools for 2x4 UR-CP100).
- **Networking & Mesh:** `net-transport` (TCP/UDP/QUIC primitives), `reticulum-mesh` (cryptographic routing and serial/packet links).
- **GPU & Compute:** `amdgpu-vulkan` (compute pipelines, shader dispatch on RADV), `amdgpu-telemetry` (DRM/sysfs hardware metrics).
- **User Interfaces:** `ui-gpu` (hardware-accelerated desktop UI, e.g., GPUI), `ui-cpu` (software-rendered UI, e.g., egui/TUI), `ui-web` (lightweight web UI / WASM).
- **Embedded & Bare-Metal:** `microelectronics-io` (`no_std` hardware abstractions, VCD/waveform parsers), `riscv-kernel` (`riscv64gc-unknown-none-elf` bare-metal OS experiments under KVM/QEMU).
- **Local ML & Verification:** `tensor-cpu` (lightweight `riscv64` tensor inference), `qa-harness` (Valgrind, `perf`, `miri`, and regression benchmark runners).
