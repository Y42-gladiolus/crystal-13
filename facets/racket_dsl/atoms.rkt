#lang racket
(provide define-atom show-atoms export-to-json)

(define atoms (make-hash))

(define-syntax (define-atom stx)
  (syntax-case stx ()
    [(_ name #:duration dur #:depends-on deps #:resources res)
     #'(begin
         (hash-set! atoms 'name
           (hash 'id 'name 'duration dur 'dependencies deps 'resources res))
         (printf "Атом '~a' создан\n" 'name))]))

(define (show-atoms)
  (printf "\n=== Все атомы ===\n")
  (for ([(id data) (in-hash atoms)])
    (printf "  ~a: duration=~a\n" id (hash-ref data 'duration)))
  (printf "Всего: ~a\n" (hash-count atoms)))

(define (export-to-json filepath)
  (with-output-to-file filepath #:exists 'replace
    (lambda () (write (hash->list atoms)))))

(define-atom build_core #:duration 10 #:depends-on '() #:resources '())
(define-atom compile_libs #:duration 5 #:depends-on '(build_core) #:resources '())
(define-atom run_tests #:duration 8 #:depends-on '(build_core) #:resources '())
(define-atom deploy #:duration 3 #:depends-on '(compile_libs run_tests) #:resources '())

(show-atoms)
(export-to-json "/home/yuri/workbench/polyatom_core/artifacts/atoms_data.json")
(printf "Экспорт завершён\n")
