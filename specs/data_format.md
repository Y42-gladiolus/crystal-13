# Формат Обмена Данными: PolyAtom JSON Schema

## Путь
/home/yuri/workbench/polyatom_core/specs/data_format.md

## Версия
1.0

## Описание
Этот документ определяет формат JSON для обмена данными между гранями проекта.

## Схема атома

```json
{
  "id": "string",
  "duration": "integer (>= 0)",
  "dependencies": ["array of strings"],
  "resources": [["string", "integer"]]
}
Пример валидного вывода
[
  {
    "id": "build_core",
    "duration": 10,
    "dependencies": [],
    "resources": []
  },
  {
    "id": "compile_libs",
    "duration": 5,
    "dependencies": ["build_core"],
    "resources": []
  }
]
Правила валидации

    id — уникальная строка, без пробелов
    duration — неотрицательное целое число
    dependencies — массив строк (ID других атомов)
    resources — массив кортежей [имя, количество]
Генераторы
Язык
	
Файл
	
Функция
Racket
	
facets/racket_dsl/atoms.rkt
	
export-to-json
Потребители
Язык
	
Файл
	
Функция
Rust
	
facets/rust_facet/src/parser.rs
	
load_atoms_from_json
Проверка валидности
# Быстрая проверка JSON
cat /home/yuri/workbench/polyatom_core/artifacts/atoms_data.json | python3 -m json.tool

# Проверка схемы (требуется jsonschema)
jsonschema -i /home/yuri/workbench/polyatom_core/artifacts/atoms_data.json /home/yuri/workbench/polyatom_core/specs/atom_schema.json
