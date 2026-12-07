; Wrong order
(flatmap
    (lambda (new-row)
        (map (lambda (rest-of-queens)
                (adjoin-position 
                new-row k rest-of-queens))
            (queen-cols (- k 1))))
        (enumerate-interval 1 board-size))

; Correct order
 (flatmap
    (lambda (rest-of-queens)
        (map (lambda (new-row)
                (adjoin-position 
                new-row k rest-of-queens))
                (enumerate-interval 1 board-size)))
        (queen-cols (- k 1)))

; The problem is that the queen-cols is put within the lambda for the wrong order
; this means that every time flatmap is used on a new row, queen-cols k-1 is computed from scratch
; This means that if queens runs in T with the correct order, then it will run in ~8^8T for the wrong order