#!/bin/bash
# PolyAtom Core: Полный бенчмарк

echo "========================================"
echo "POLYATOM CORE: FULL BENCHMARK"
echo "WSL2: 32GB RAM, 4 cores, 8 threads"
echo "========================================"
echo ""

echo "[1/4] Компиляция..."
echo "----------------------------------------"

echo "Rust:"
cd /home/yuri/workbench/polyatom_core/facets/rust_facet
cargo clean > /dev/null 2>&1
time cargo build --release > /dev/null 2>&1

echo "OCaml:"
cd /home/yuri/workbench/polyatom_core/facets/ocaml_facet
dune clean > /dev/null 2>&1
time dune build --release > /dev/null 2>&1

echo "Zig:"
cd /home/yuri/workbench/polyatom_core/facets/zig_facet
time zig build-exe src/json_read.zig -O ReleaseFast > /dev/null 2>&1

echo "Nim:"
cd /home/yuri/workbench/polyatom_core/facets/nim_facet
time nim c -d:release src/json_read.nim > /dev/null 2>&1

echo ""
echo "[2/4] Выполнение (100 запусков)..."
echo "----------------------------------------"

echo "Rust:"
cd /home/yuri/workbench/polyatom_core/facets/rust_facet
time (for i in {1..100}; do cargo run --release --quiet > /dev/null 2>&1; done) 2>&1 | grep real

echo "OCaml:"
cd /home/yuri/workbench/polyatom_core/facets/ocaml_facet
time (for i in {1..100}; do ./_build/default/src/main.exe > /dev/null 2>&1; done) 2>&1 | grep real

echo "Zig:"
cd /home/yuri/workbench/polyatom_core/facets/zig_facet
time (for i in {1..100}; do ./json_read > /dev/null 2>&1; done) 2>&1 | grep real

echo "Nim:"
cd /home/yuri/workbench/polyatom_core/facets/nim_facet
time (for i in {1..100}; do ./src/json_read > /dev/null 2>&1; done) 2>&1 | grep real

echo ""
echo "[3/4] Память..."
echo "----------------------------------------"

echo "Rust:"
/usr/bin/time -v /home/yuri/workbench/polyatom_core/facets/rust_facet/target/release/rust_facet 2>&1 | grep "Maximum resident set size"

echo "OCaml:"
/usr/bin/time -v /home/yuri/workbench/polyatom_core/facets/ocaml_facet/_build/default/src/main.exe 2>&1 | grep "Maximum resident set size"

echo "Zig:"
/usr/bin/time -v /home/yuri/workbench/polyatom_core/facets/zig_facet/json_read 2>&1 | grep "Maximum resident set size"

echo "Nim:"
/usr/bin/time -v /home/yuri/workbench/polyatom_core/facets/nim_facet/src/json_read 2>&1 | grep "Maximum resident set size"

echo ""
echo "[4/4] Lean4..."
echo "----------------------------------------"

cd /home/yuri/workbench/polyatom_core/facets/lean_proof/src
time (for f in *.lean; do lean --make "$f" > /dev/null 2>&1; done) 2>&1 | grep real

echo ""
echo "========================================"
echo "BENCHMARK COMPLETE"
echo "========================================"
