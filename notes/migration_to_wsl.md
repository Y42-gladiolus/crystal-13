# Миграция PolyAtom Core на Windows + WSL

## Целевая среда
- Windows 10/11 + WSL2 (Ubuntu 22.04)
- Тот же репозиторий: codeberg.org/Y42-gladiolus/polyatom-core

## Что переносится автоматически
- [ ] Исходный код (все языки)
- [ ] Документация (markdown, org)
- [ ] Git история
- [ ] Артефакты (JSON файлы)

## Что требует переустановки
| Компонент | Команда для WSL | Примечание |
|-----------|----------------|------------|
| Rust | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh` | rustup |
| OCaml | `sudo apt install ocaml opam` + `opam init` | opam switch |
| Racket | `sudo apt install racket` | или с racket-lang.org |
| Lean4 | `curl https://raw.githubusercontent.com/leanprover/lean4/master/elan-init.sh -sSf | sh` | elan |
| Zig | `sudo apt install zig` | или с ziglang.org |
| Nim | `sudo apt install nim` | |
| Coq | `sudo apt install coq` | |

## Проверка после миграции
```bash
# Скрипт проверки
./scripts/check_all.sh

