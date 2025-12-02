#!/usr/bin/env sh
exec guile -e main -s "$0" "$@"
!#

(use-modules (ice-9 match)
             (ice-9 peg)
             (ice-9 textual-ports))

(define-peg-string-patterns
  "safeline <- direction count !.
direction <-- [LR]
count <-- [0-9]+
")

(define (unlock-decoy-safe port dial counter)
  (display "Dial was on ")
  (display dial)
  (display ", and counter on ")
  (display counter)
  (newline)
  (define line (get-line port))
  (cond ((eof-object? line) counter)
        (else
         (let ((xxx (peg:tree (match-pattern safeline line))))
           (let (
                 (dir (cadar xxx))
                 (amount (cadadr xxx)))
             (let ((amountnum (modulo
                               (+ dial (
                               *
                               (if (equal? dir "L") -1 1)
                               (string->number amount)))
                               100)))
               (display "Dial moved by ")
               (display line)
               (display ", now on on ")
               (display amountnum)
               (newline)
               (newline)
               (+ amountnum (unlock-decoy-safe port amountnum
                                               (if (equal? amountnum 0) (1+ counter) counter)
                                                               )))
               )))))

(define (main args)
  ;; (display (peg:tree (match-pattern safeline "R23")))

  (match args
    ((prog fn)
     (display "Going to process ")
     (display fn)
     (display " with ")
     (display prog)
     (newline)
     (display (call-with-input-file fn
                (lambda (f)
                (unlock-decoy-safe f 50 0)))))
    (x
     (display "Give filename as argument"))
    (()
     (display "Cannot happen!!"))))

; Local Variables:
; mode: Scheme
; End:
