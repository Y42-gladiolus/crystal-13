#lang racket
(require json)

;; ПРАВИЛО: ключи хеша - символы (авто-конвертация)
;;          ВСЕ значения - строки/числа/списки строк (ручная конвертация)
(define atoms (make-hash))

(hash-set! atoms 'build_core 
  (hasheq 'id "build_core"           ; <-- СТРОКА
          'duration 10 
          'dependencies (list)))
  
(hash-set! atoms 'compile_libs 
  (hasheq 'id "compile_libs"         ; <-- СТРОКА
          'duration 5 
          'dependencies (list "build_core")))
  
(hash-set! atoms 'run_tests 
  (hasheq 'id "run_tests"            ; <-- СТРОКА
          'duration 8 
          'dependencies (list "build_core")))
  
(hash-set! atoms 'deploy 
  (hasheq 'id "deploy"               ; <-- СТРОКА
          'duration 3 
          'dependencies (list "compile_libs" "run_tests")))

;; Показываем
(printf "\n=== Атомы ===\n")
(for ([(id data) (in-hash atoms)])
  (printf "  ~a: duration=~a\n" id (hash-ref data 'duration)))
(printf "Всего: ~a\n" (hash-count atoms))

;; Экспорт
(define atom-list (hash-values atoms))

(call-with-output-file "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json"
  (lambda (port) (write-json atom-list port))
  #:exists 'replace)

(printf "JSON записан\n")
