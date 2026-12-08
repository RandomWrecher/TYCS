(define (split identity-loc split-loc)
    (define (splitter painter n)
        (if (= n 0)
            painter
            (let ((smaller (splitter painter (- n 1))))
                (identity-loc painter (split-loc smaller smaller)))))
    splitter)