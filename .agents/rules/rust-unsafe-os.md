---
description: Rules for unsafe Rust, no_std embedded, and riscv64 bare-metal OS code
globs: ["crates/microelectronics-*/**", "crates/riscv-*/**"]
---
- Explicit crate-level `#![allow(unsafe_code)]` is permitted ONLY here with a justifying comment.
- Every `unsafe` block MUST have a `// SAFETY:` comment proving invariants (alignment, lifetime, MMIO volatility, aliasing).
- Never assume RVV (RISC-V Vector extension) exists on the target CPU (UR-DP1000 is RV64GCBH).
- Use `core::ptr::{read_volatile, write_volatile}` for hardware registers.
