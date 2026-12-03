# Atlas — Rust Reference Library & Local Swarm Tooling

## Execution Environment
- **Edit locally** in `/home/nicolas/titan-repos/atlas` (NFSv4 mount).
- **Never run `cargo` locally** (host is x86_64). Run all builds/tests on `titan` (`riscv64`, 8 cores, no RVV, AMD RX 7600 8GB Vulkan RADV) via `just`:
  - `just fmt`
  - `just check <crate>`
  - `just test <crate>`
  - `just bench <crate>`

## Architecture & Crate Map
- Read `@ARCHITECTURE.md` before creating new crates or planning cross-crate changes.
- Start small: add crates incrementally only as needed.

## Engineering Invariants
1. **Minimal Dependencies & `std`-First:** Prefer `std` and custom zero-overhead implementations over third-party crates unless a dependency is demonstrably mature, maintained, and efficient on `riscv64`. Declare dependencies inside each crate's `Cargo.toml`, classified by use case.
2. **Crate Contract:** Every crate MUST include `SPEC.md` (≤ 100 lines, describing responsibility, invariants, and dependency rationale), `Cargo.toml` (`[lints] workspace = true`), `src/lib.rs` with runnable doc-tests, `tests/` (unit + edge cases), and `benches/`.
3. **Zero Panics in Library Code:** No `unwrap()`, `expect()`, `panic!()`, `todo!()`, or `dbg!()` outside `tests/`. Expose typed errors.
4. **Verification Gate:** Never finish a coding task until `just fmt`, `just check <crate>`, and `just test <crate>` pass cleanly.