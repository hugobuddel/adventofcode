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

(define (walk prog)
  (display prog)
  (display " ")
  (display
   (walkin (string->list prog)
           (circular-list #\r #\o #\y #\g #\b #\v)))
  (newline))

(walk "obbvb")
(walk "roygbv")
(walk "vbgyor")
(walk "vvvvvv")
(let ((port (open-input-file "input")))
  (walk (get-line port)))
