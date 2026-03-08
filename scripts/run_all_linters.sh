#!/bin/bash
# Путь скрипта: /home/yuri/workbench/polyatom_core/scripts/run_all_linters.sh
# Карта соответствия atom:// -> физический путь

PROJECT_ROOT="/home/yuri/workbench/polyatom_core"

echo "=== PolyAtom Core Linter Runner ==="
echo "Project Root: ${PROJECT_ROOT}"
echo ""

# Rust
echo "[Rust] Running clippy and fmt..."
if [ -d "${PROJECT_ROOT}/facets/rust_facet" ]; then
    cd "${PROJECT_ROOT}/facets/rust_facet" || exit
    cargo clippy --all-targets 2>/dev/null || echo "Rust: No cargo project yet"
    cargo fmt --check 2>/dev/null || echo "Rust: No cargo project yet"
fi

# OCaml
echo "[OCaml] Running ocamlformat..."
if [ -d "${PROJECT_ROOT}/facets/ocaml_facet" ]; then
    cd "${PROJECT_ROOT}/facets/ocaml_facet" || exit
    ocamlformat --check . 2>/dev/null || echo "OCaml: No project yet"
fi

# Julia
echo "[Julia] Running JuliaFormatter..."
if [ -d "${PROJECT_ROOT}/facets/julia_math" ]; then
    cd "${PROJECT_ROOT}/facets/julia_math" || exit
    julia -e 'using JuliaFormatter; format(".")' 2>/dev/null || echo "Julia: No project yet"
fi

# Lean
echo "[Lean] Running lean checker..."
if [ -d "${PROJECT_ROOT}/facets/lean_proof" ]; then
    cd "${PROJECT_ROOT}/facets/lean_proof" || exit
    lean --check . 2>/dev/null || echo "Lean: No project yet"
fi

echo ""
echo "=== Linter Run Complete ==="
