(use-modules (ice-9 textual-ports)
             (srfi srfi-1))

(define (walkin prog waypoints)
  (if (null? prog)
      0
      (begin
        (let* ((looking-for (first prog))
               (pred (lambda (x) (not (char=? x looking-for))))
               (found (take-while pred waypoints))
               (left (member looking-for waypoints))
               (count (length found)))
          (+ (if (eq? count 0) 6 count) (walkin (cdr prog) left))))))

(define waypoints (circular-list #\r #\o #\y #\g #\b #\v))

(define (sortkey el)
  (length (member el (list #\o #\y #\g #\b #\v #\r))))

(define (comp el1 el2)
  (< (sortkey el1) (sortkey el2)))

(define (walk prog)
  (display prog)
  (display " ")
  (display
   (walkin (string->list prog)
           waypoints))
  (newline))

(define (sortprog prog)
  (sort prog comp))

(walk "obbvb")
(walk "roygbv")
(walk "vbgyor")
(walk "vvvvvv")

(walk "rybryb")
(display (sortprog "rybryb")) (newline)
(walk (sortprog "rybryb"))
(walk (sortprog "vrvbvg"))
(walk (sortprog "groovyyoyo"))
(walk (sortprog "roygbvroygbvroygbv"))

(let* ((port (open-input-file "input"))
       (prog (get-line port)))
  (walk prog)
  (walk (sortprog prog)))
