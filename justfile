set shell := ["bash", "-euo", "pipefail", "-c"]

titan_dir := "/srv/titan/repos/atlas"

# Formatage strict
fmt:
    ssh titan "source ~/.cargo/env && cd {{titan_dir}} && cargo fmt --all --check"

# Clippy strict, sortie bornee a 60 lignes pour economiser le contexte LLM
check crate:
    ssh titan "source ~/.cargo/env && cd {{titan_dir}} && cargo clippy -p {{crate}} --all-targets --message-format=short -- -D warnings 2>&1 | head -n 60"

# Tests rapides via nextest (affiche uniquement les echecs)
test crate:
    ssh titan "source ~/.cargo/env && cd {{titan_dir}} && cargo nextest run -p {{crate}} --status-level=fail --final-status-level=fail"

# Benchmark rapide
bench crate:
    ssh titan "source ~/.cargo/env && cd {{titan_dir}} && cargo bench -p {{crate}} -- --quick 2>&1 | tail -n 40"

# Audit dependances & licences
audit:
    ssh titan "source ~/.cargo/env && cd {{titan_dir}} && cargo deny check && cargo audit"

# Etat GPU RX 7600 & VRAM sur la Titan
gpu:
    ssh titan "vulkaninfo --summary | grep -E 'deviceName|driverName' && cat /sys/class/drm/card*/device/mem_info_vram_used 2>/dev/null || true"
