(use-modules (ice-9 textual-ports)
             (srfi srfi-1))

(let ((containers (list))
      (port (open-input-file "example.txt")))
  (while (not (eof-object? (lookahead-char port)))
    (let ((n (get-line port)))
      (let ((count (if (assoc n containers) (cdr (assoc n containers)) 0)))
        (display n) (newline)
        (display count) (newline)
        (set! containers
              (assoc-set! containers n (1+ count)))
        (display containers) (newline)
        (newline)))))
