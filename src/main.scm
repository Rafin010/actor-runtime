;; actor-runtime — Minimal actor runtime.
(define (normalize tokens)
  (if (null? tokens) ""
      (string-append (car tokens)
                     (if (null? (cdr tokens)) "" " ")
                     (normalize (cdr tokens)))))

(define tokens (let loop ((line (read-line)) (acc '()))
                 (if (eof-object? line)
                     (reverse acc)
                     (loop (read-line) (cons line acc)))))
(display "project=actor-runtime status=ready lines=")
(display (length tokens))
(newline)
