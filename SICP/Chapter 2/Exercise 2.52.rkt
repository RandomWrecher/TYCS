(define wave
  (list
   ;; Left arm (upper) & left side of head
   (make-segment (make-vect 0.00 0.85) (make-vect 0.15 0.60))
   (make-segment (make-vect 0.15 0.60) (make-vect 0.30 0.65))
   (make-segment (make-vect 0.30 0.65) (make-vect 0.40 0.65))
   (make-segment (make-vect 0.40 0.65) (make-vect 0.35 0.85))
   (make-segment (make-vect 0.35 0.85) (make-vect 0.40 1.00))

   ;; Right side of head & right arm (upper)
   (make-segment (make-vect 0.60 1.00) (make-vect 0.65 0.85))
   (make-segment (make-vect 0.65 0.85) (make-vect 0.60 0.65))
   (make-segment (make-vect 0.60 0.65) (make-vect 0.75 0.65))
   (make-segment (make-vect 0.75 0.65) (make-vect 1.00 0.35))

   ;; Right arm (lower) & right leg (outer)
   (make-segment (make-vect 1.00 0.15) (make-vect 0.60 0.45))
   (make-segment (make-vect 0.60 0.45) (make-vect 0.75 0.00))

   ;; Inner legs
   (make-segment (make-vect 0.40 0.00) (make-vect 0.50 0.30))
   (make-segment (make-vect 0.50 0.30) (make-vect 0.60 0.00))

   ;; Left leg (outer) & left arm (lower)
   (make-segment (make-vect 0.25 0.00) (make-vect 0.35 0.50))
   (make-segment (make-vect 0.35 0.50) (make-vect 0.30 0.60))
   (make-segment (make-vect 0.30 0.60) (make-vect 0.15 0.40))
   (make-segment (make-vect 0.15 0.40) (make-vect 0.00 0.65))
   ; Additional segments
   (make-segment (make-vect 0.2 0.2) (make-vect 0.1 0.1))
   (make-segment (make-vect 0.8 0.0) (make-vect 0.6 0.5))))

(define wave-painter (segments->painter wave))

; Changing corner-split
(define (corner-split painter n)
  (if (= n 0)
      painter
      (let ((up (up-split painter (- n 1)))
            (right (right-split painter 
                                (- n 1))))
        (let ((top-left up)
              (bottom-right right)
              (corner (corner-split painter 
                                    (- n 1))))
          (beside (below painter top-left)
                  (below bottom-right 
                         corner))))))

; Changing square-limit
(define (square-limit painter n)
  (let ((combine4 
         (square-of-four identity 
                         flip-horiz
                         flip-vert 
                         rotate180)))
    (combine4 (corner-split painter n))))