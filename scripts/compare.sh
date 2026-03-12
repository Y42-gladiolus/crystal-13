#!/bin/bash
# Сравнение результатов OCaml и Rust

PROJECT="/home/yuri/workbench/polyatom_core"

echo "=== Сравнение результатов ==="
echo ""

# Запускаем OCaml, сохраняем вывод
echo "OCaml вывод:"
cd "$PROJECT/facets/ocaml_facet"
OCAML_OUT=$(./_build/default/src/main.exe 2>&1 | grep -A 10 "План выполнения")
echo "$OCAML_OUT"
echo ""

# Запускаем Rust, сохраняем вывод
echo "Rust вывод:"
cd "$PROJECT/facets/rust_facet"
RUST_OUT=$(cargo run --quiet 2>&1 | grep -A 10 "План выполнения")
echo "$RUST_OUT"
echo ""

# Сравниваем
echo "=== Сравнение ==="
if [ "$OCAML_OUT" = "$RUST_OUT" ]; then
    echo "✅ Результаты идентичны!"
else
    echo "⚠️ Результаты отличаются (это нормально для независимых задач)"
fi
