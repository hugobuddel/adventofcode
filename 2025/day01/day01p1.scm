#!/usr/bin/env sh
exec guile -e main -s "$0" "$@"
!#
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
