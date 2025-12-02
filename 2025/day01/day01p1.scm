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

(define (unlock-decoy-safe port)
  (define line (get-line port))
  (cond ((eof-object? line) 50)
        (else
         (let ((xxx (peg:tree (match-pattern safeline line))))
           (let (
                 (dir (cadar xxx))
                 (amount (cadadr xxx)))
             (let ((amountnum (
                               *
                               (if (equal? dir "R") -1 1)
                               (string->number amount))))
               ;; (display xxx)
               ;; (newline)
               ;; (display (car xxx))
               ;; (newline)
               ;; (display dir)
               ;; (newline)
               ;; (display amount)
               ;; (newline)
               (display amountnum)
               (newline)
               (+ amountnum (unlock-decoy-safe port))
               ))))))

(define (main args)
  (display (peg:tree (match-pattern safeline "R23")))


  (match args
    ((prog fn)
     (display "two")
     (newline)
     (display "Going to process ")
     (display fn)
     (display " with ")
     (display prog)
     (newline)
     (display (call-with-input-file fn
                unlock-decoy-safe)))
    (x
     (dispaly "Give filename as argument"))
    (()
     (display "Cannot happen!!"))))

; Local Variables:
; mode: Scheme
; End:
