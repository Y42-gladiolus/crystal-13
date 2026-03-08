# Контракт Интерфейса Между Гранями

## Путь документа
/home/yuri/workbench/polyatom_core/specs/interface_contract.md

## Входные данные
- Формат: S-выражения (Racket DSL)
- Путь: /home/yuri/workbench/polyatom_core/artifacts/input_atoms.scm

## Выходные данные
- Формат: JSON с планом выполнения
- Путь: /home/yuri/workbench/polyatom_core/artifacts/output_plan.json

## API Границ

### Rust Facet
- Функция: parse_and_execute(input_path, output_path)
- Ошибка: Result<Plan, ExecutionError>

### OCaml Facet
- Функция: resolve_dependencies(atom_list)
- Ошибка: (graph_result, error_option)

### ATS2 Facet
- Функция: allocate_resources(atom_list)
- Гарантия: память освобождается (линейные типы)

### Julia Facet
- Функция: optimize_weights(atom_list)
- Возврат: Vector{Float64} весовых коэффициентов

### Lean Facet
- Теорема: verify_plan_correctness(plan)
- Доказательство: терм типа CorrectPlan plan

## Протокол обмена
Все грани обмениваются данными через:
  /home/yuri/workbench/polyatom_core/artifacts/intermediate/
