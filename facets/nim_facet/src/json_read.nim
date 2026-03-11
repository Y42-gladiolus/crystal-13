# Nim: Чтение JSON от Racket
# Путь: facets/nim_facet/src/json_read.nim

import std/[json, os]

echo "=== PolyAtom Core: Nim JSON Reader ==="

# Читаем файл
let content = readFile("/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json")
echo "JSON прочитан (", content.len, " байт)"

# Парсим JSON (переименовали json → jsonData)
let jsonData = parseJson(content)
echo "Атомов в JSON: ", jsonData.len

# Выводим первый атом
if jsonData.len > 0:
  echo "Первый атом: ", jsonData[0]

echo "✅ Nim JSON Reader работает!"


