#!/bin/bash
# ATS2 Quick Start

PROJECT="/home/yuri/workbench/polyatom_core"
ATS2="$PROJECT/facets/ats2_facet"

echo "=== ATS2 Quick Start ==="
echo ""

# 1. Проверка окружения
echo "[1/5] Проверка окружения..."
which patscc && patscc --version | head -1
which gcc && gcc --version | head -1
echo ""

# 2. Hello World
echo "[2/5] Hello World..."
cd "$ATS2"
make hello 2>&1 | tail -5
./build/hello
echo ""

# 3. Linear File
echo "[3/5] Linear File..."
make linear_file 2>&1 | tail -5
./build/linear_file
echo ""

# 4. Проверка артефакта
echo "[4/5] Проверка файла..."
cat "$PROJECT/artifacts/ats2_test.txt"
echo ""

# 5. Учебные материалы
echo "[5/5] Учебные материалы:"
echo "  - $PROJECT/facets/ats2_facet/src/"
echo "  - /home/yuri/workbench/polyatom_study/ats2/"
echo ""

echo "=== ATS2 Ready ==="
