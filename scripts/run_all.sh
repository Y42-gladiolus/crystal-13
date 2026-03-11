#!/bin/bash
# PolyAtom Core: Запуск всех граней

PROJECT="/home/yuri/workbench/polyatom_core"
ARTIFACTS="$PROJECT/artifacts"

echo "=== PolyAtom Core: Integration Run ==="
echo ""

# 1. Racket - генерация JSON
echo "[1/3] Racket: Генерация JSON..."
cd "$PROJECT/facets/racket_dsl"
racket atoms.rkt
echo ""

# 2. OCaml - топологическая сортировка
echo "[2/3] OCaml: Топологическая сортировка..."
cd "$PROJECT/facets/ocaml_facet"
dune build 2>&1 | tail -3
./_build/default/src/main.exe
echo ""

# 3. Rust - топологическая сортировка
echo "[3/3] Rust: Топологическая сортировка..."
cd "$PROJECT/facets/rust_facet"
cargo run 2>&1 | tail -10
echo ""

echo "=== Integration Complete ==="
