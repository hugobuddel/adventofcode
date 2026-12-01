(use-modules (ice-9 textual-ports))


(let ((port (open-input-file "example.txt")))
  (while (not (eof-object? (lookahead-char port)))
    (let ((n (get-line port)))
      (display n) (newline)
           )
    ))
