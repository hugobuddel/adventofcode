#!/usr/bin/env sh
exec guile -e main -s "$0" "$@"
!#

(use-modules (ice-9 match)
             (ice-9 textual-ports))

(define (unlock-decoy-safe port)
  (display port))

(define (main args)
  (match args
    ((prog fn)
     (display "two")
     (newline)
     (display "Going to process ")
     (display fn)
     (display " with ")
     (display prog)
     (newline)
     (call-with-input-file fn
       unlock-decoy-safe))
    (x
     (display "Give filename as argument"))
    (()
     (display "Cannot happen!!"))))

; Local Variables:
; mode: Scheme
; End:
