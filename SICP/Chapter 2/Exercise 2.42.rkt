(define (queens board-size)
  (define (queen-cols k)
    (if (= k 0)
        (list empty-board)
        (filter
         (lambda (positions) 
           (safe? k positions))
         (flatmap
          (lambda (rest-of-queens)
            (map (lambda (new-row)
                   (adjoin-position 
                    new-row 
                    k 
                    rest-of-queens))
                 (enumerate-interval 
                  1 
                  board-size)))
          (queen-cols (- k 1))))))
  (queen-cols board-size))

(define (make-pos row col) (cons row col))
(define (pos-row pos) (car pos))
(define (pos-col pos) (cdr pos))

(define empty-board '())
(define (adjoin-position new-row k rest-of-queens)
    (cons (make-pos new-row k) rest-of-queens))

(define (attacks? q1 q2)
    (let ((r1 (pos-row q1))
          (c1 (pos-col q1))
          (r2 (pos-row q2))
          (c2 (pos-col q2)))
    (or (= r1 r2)
        (= (abs (- r1 r2))
           (abs (- c1 c2))))))

(define (safe? k positions)
    (let ((new-queen (car positions))
          (other-queens (cdr positions)))
        (define (iter rest)
            (cond ((null? rest) #t)
                  ((attacks? new-queen (car rest)) #f)
                  (else (iter (cdr rest)))))
        (iter other-queens)))

(define (filter predicate sequence)
  (cond ((null? sequence) '())
        ((predicate (car sequence))
         (cons (car sequence)
               (filter predicate (cdr sequence))))
        (else (filter predicate (cdr sequence)))))

(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))

(define (enumerate-interval low high)
  (if (> low high)
      '()
      (cons low (enumerate-interval (+ low 1) high))))

(define (flatmap proc seq)
  (accumulate append '() (map proc seq)))

(display (length (queens 8)))
