(define (segments->painter segment-list)
  (lambda (frame)
    (for-each
     (lambda (segment)
       (draw-line
        ((frame-coord-map frame) 
         (start-segment segment))
        ((frame-coord-map frame) 
         (end-segment segment))))
     segment-list)))
    
(define outline (list 
                    (make-segment (make-vect 0 0) (make-vect 0 1))
                    (make-segment (make-vect 0 1) (make-vect 1 1)) 
                    (make-segment (make-vect 1 1) (make-vect 1 0))
                    (make-segment (make-vect 1 0) (make-vect 0 0))))
(define ex (list 
                    (make-segment (make-vect 0 0) (make-vect 1 1)) 
                    (make-segment (make-vect 0 1) (make-vect 1 0))))
(define diamond (list
                    (make-segment (make-vect 0 0.5) (make-vect 0.5 1))
                    (make-segment (make-vect 0.5 1) (make-vect 1 0.5)) 
                    (make-segment (make-vect 1 0.5) (make-vect 0.5 0)) 
                    (make-segment (make-vect 0.5 0) (make-vect 0 0.5))))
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
   (make-segment (make-vect 0.15 0.40) (make-vect 0.00 0.65))))

(define outline-painter (segments->painter outline))
(define ex-painter (segments->painter ex))
(define diamond-painter (segments->painter diamond))
(define wave-painter (segments->painter wave))