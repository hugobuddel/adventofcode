(use-modules (srfi srfi-1))

(define (walkin prog waypoints)
  ;; (if (null? prog)
  ;;     0
      (begin
      (display prog) (newline)
      (display (take waypoints 11)) (newline)
      (define looking-for (first prog))
      (display looking-for) (newline)
      (display (find (lambda (x) #t) waypoints)) (newline)
      (display (find (lambda (x)
                       (display x)
                       (display looking-for)
                       (display (char=? x looking-for))
                       (newline) (equal? x looking-for)) waypoints))
      (define (pred x) (not (char=? x looking-for)))
      (define found (take-while pred waypoints))
      (define left (member looking-for waypoints))
      (define count (length found))
      (display count)
      (display found) (newline)
      (display left) (newline)
      
      (newline)
      ;; (+ count (walkin (cdr prog) left))
      ;; )
  ))

(define (walk prog)
  (walkin (string->list prog)
          (circular-list #\r #\o #\y #\g #\b #\v)))


(walk "obbvb")

