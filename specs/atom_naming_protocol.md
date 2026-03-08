# Протокол Идентификации Атомов (Atom Naming Protocol)

## Путь документа
/home/yuri/workbench/polyatom_core/specs/atom_naming_protocol.md

## Правило 1: Запрет относительных путей
Внутри кода проекта запрещена конструкция `../`.
Все пути должны быть абсолютными или резолвиться через центральный реестр.

## Правило 2: Единый реестр атомов
Все модули обращаются друг к другу через URI-подобную схему:
  atom://facet_name/module_name

Пример:
  atom://rust_facet/graph_solver
  atom://ocaml_facet/dependency_resolver

## Правило 3: Физическая мапа
Скрипт /home/yuri/workbench/polyatom_core/scripts/run_all_linters.sh
содержит карту соответствия atom:// -> /home/yuri/workbench/polyatom_core/...

## Правило 4: Нейминг файлов
Имя файла должно совпадать с именем основной функции/типа внутри.
Пример:
  GraphSolver.rkt -> функция graph-solver
  graph_solver.rs -> функция graph_solver
  GraphSolver.ml -> модуль GraphSolver

## Правило 5: Структура граней
Каждая грань (facet) содержит:
  - /home/yuri/workbench/polyatom_core/facets/{name}/src
  - /home/yuri/workbench/polyatom_core/facets/{name}/tests
  - /home/yuri/workbench/polyatom_core/facets/{name}/README.md

## Правило 6: Версионирование
Каждая грань имеет свой файл версии:
  /home/yuri/workbench/polyatom_core/facets/{name}/VERSION
