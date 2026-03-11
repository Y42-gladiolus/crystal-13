# Чек-лист миграции на Windows + WSL

## До переезда
- [ ] `git push --all` — всё на Codeberg
- [ ] `git status` — чисто, нет незакоммиченных изменений
- [ ] Скопировать `~/.ssh/id_ed25519` — для git без пароля
- [ ] Запомнить версии языков (см. ниже)

## Версии языков (зафиксировать)
```bash
rustc --version      # Rust
ocaml --version      # OCaml
racket --version     # Racket
lean --version       # Lean4
zig version          # Zig
nim --version        # Nim
coqc --version       # Coq
После установки WSL

    Ubuntu 22.04 из Microsoft Store
    sudo apt update && sudo apt upgrade
    Клонировать репозиторий: git clone git@codeberg.org:Y42-gladiolus/polyatom-core.git
    Запустить ./scripts/validate_all.sh — проверить что всё работает

Потенциальные проблемы
Проблема
	
Решение
Пути изменились
	
Обновить в конфигах /home/yuri/ → /home/username/
Нет прав на запуск
	
chmod +x scripts/*.sh
Git просит пароль
	
Настроить SSH ключи заново
Проверка после миграции
./scripts/validate_all.sh
Если все ✅ — миграция успешна!
