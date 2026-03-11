# PolyAtom Core

## Путь проекта
/home/yuri/workbench/polyatom_core

## Описание
Верифицируемый планировщик ресурсов с полиморфной реализацией на 7 языках.

## Структура
- /home/yuri/workbench/polyatom_core/specs - Спецификации и контракты
- /home/yuri/workbench/polyatom_core/notes - Заметки и журнал
- /home/yuri/workbench/polyatom_core/facets - Реализации по языкам
- /home/yuri/workbench/polyatom_core/solvers - Конфигурация Z3
- /home/yuri/workbench/polyatom_core/benchmarks - Результаты тестов
- /home/yuri/workbench/polyatom_core/scripts - Скрипты автоматизации
- /home/yuri/workbench/polyatom_core/artifacts - Промежуточные данные

## Быстрый старт
1. Заполнить /home/yuri/workbench/polyatom_core/notes/setup_env.md версиями
2. Запустить /home/yuri/workbench/polyatom_core/scripts/run_all_linters.sh
3. Начать с Racket DSL в /home/yuri/workbench/polyatom_core/facets/racket_dsl

## Документация
- /home/yuri/workbench/polyatom_core/notes/project_journal.md
- /home/yuri/workbench/polyatom_core/specs/atom_naming_protocol.md
- /home/yuri/workbench/polyatom_core/specs/math_model.md
# PolyAtom Core

Верифицируемый планировщик задач с полиморфной реализацией.

## Грани

| Язык | Статус | Роль |
|------|--------|------|
| Rust | ✅ | Системное ядро |
| OCaml | ✅ | Функциональная альтернатива |
| Racket | ✅ | DSL для описания задач |
| ATS2 | 🟡 | Линейные типы (пауза) |
| Lean4 | ✅ | Формальные доказательства |

## Быстрый старт

```bash
# Racket → JSON
cd facets/racket_dsl && racket atoms.rkt

# Rust → Plan
cd facets/rust_facet && cargo run

# OCaml → Plan
cd facets/ocaml_facet && dune build && ./_build/default/src/main.exe

# PolyAtom Core

Верифицируемый планировщик задач с полиморфной реализацией.

## 🎯 Цель

Исследование подходов к верификации через реализацию единого алгоритма
(топологическая сортировка графа зависимостей) на разных языках.

## 📊 Статус граней

| Язык | Статус | Роль |
|------|--------|------|
| **Racket** | ✅ | DSL для описания задач |
| **OCaml** | ✅ | Функциональная реализация |
| **Rust** | ✅ | Системная реализация |
| **ATS2** | 🟡 | Линейные типы (пауза) |
| **Lean4** | ✅ | Формальные доказательства |

## 🚀 Быстрый старт

```bash
# Запустить все грани
./scripts/run_all.sh

# Сравнить результаты
./scripts/compare.sh


Структура

polyatom_core/
├── facets/          # Реализации на языках
├── scripts/         # Скрипты интеграции
├── notes/           # Документация и журналы
├── specs/           # Спецификации формата
└── artifacts/       # Выходные данные

Документация

notes/project_journal.md — история проекта
notes/compiler_wars.md — уроки и ошибки
notes/integration_report.md — отчёт об интеграции
Достижения

    ✅ 3 грани интегрированы через JSON
    ✅ Топологическая сортировка работает
    ✅ 40+ уроков задокументировано
    ✅ Учебные материалы созданы
 Контакты
Репозиторий: https://codeberg.org/Y42-gladiolus/polyatom-core

