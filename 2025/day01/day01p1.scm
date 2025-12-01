#!/usr/bin/env sh
exec guile -e main -s "$0" "$@"
!#

(use-modules (ice-9 match))
(use-modules (ice-9 textual-ports))


(define (main args)
  (display args)
  (newline)
  (display args)
  (newline)
  (display (car args))
  (newline)
  (display (cdr args))
  (newline)
  (display (cadr args))
  (call-with-input-file (cadr args)
    (lambda (port)
      (display port)))
;  (map (lambda (arg) (display arg) (display " "))
;       (cdr args))
;
)

; Local Variables:
; mode: Scheme
; End:
