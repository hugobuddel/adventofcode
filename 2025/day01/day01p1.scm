#!/usr/bin/env sh
exec guile -e main -s "$0" "$@"
!#
(define (main args)
  (map (lambda (arg) (display arg) (display " "))
       (cdr args))
  (newline))
