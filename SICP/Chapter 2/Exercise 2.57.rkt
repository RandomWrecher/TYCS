;--------Addition-------------
(define (sum? x)
  (and (pair? x) (eq? (car x) '+)))

(define (addend s) (cadr s))
(define (augend s) (make-sum-list (cddr s)))

(define (make-sum . terms)
    (make-sum-list terms))

(define (make-sum-list terms)
    (let ((num-sum (accumulate + 0 (filter number? terms)))
          (syms (filter (lambda (x) (not (number? x))) terms)))
        (cond ((null? syms) num-sum)
              ((= num-sum 0)
               (if (null? (cdr syms))
                   (car syms)
                   (cons '+ syms)))
               (else (cons '+ (append syms (list num-sum)))))))

;----------Multiplication----------
(define (product? x)
  (and (pair? x) (eq? (car x) '*)))

(define (multiplier p) (cadr p))
(define (multiplicand p) (make-product-list (cddr p)))

(define (make-product . terms)
  (make-product-list terms))

(define (make-product-list terms)
    (let ((num-prod (accumulate * 1 (filter number? terms)))
          (syms (filter (lambda (x) (not (number? x))) terms)))
        (cond ((= num-prod 0) 0)
              ((null? sysm) num-prod)
              ((= num-prod 1)
               (if (null? (cdr syms))
                   (car syms)
                   (cons '* syms)))
               (else (cons '* (cons num-prod syms))))))

;------Exponentiation--------------
(define (exponentiation? x)
    (and (pair? x) (eq? (car x) '**)))

(define (base x) (cadr x))
(define (exponent x) (caddr x))

(define (make-exponentiation e1 e2)
    (cond ((=number? e2 0) 1)
          ((=number? e2 1) e1)
          (else (list '** e1 e2))))

;--------General--------------
(define (=number? exp num)
  (and (number? exp) (= exp num)))

(define (variable? x) (symbol? x))

(define (same-variable? v1 v2)
  (and (variable? v1)
       (variable? v2)
       (eq? v1 v2)))

(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))

(define (filter predicate sequence)
  (cond ((null? sequence) '())
        ((predicate (car sequence))
         (cons (car sequence)
               (filter predicate (cdr sequence))))
        (else (filter predicate (cdr sequence)))))

;-------Main Function----------
(define (deriv exp var)
  (cond ((number? exp) 0)
        ((variable? exp)
         (if (same-variable? exp var) 1 0))
        ((sum? exp)
         (make-sum (deriv (addend exp) var)
                   (deriv (augend exp) var)))
        ((product? exp)
         (make-sum
          (make-product 
           (multiplier exp)
           (deriv (multiplicand exp) var))
          (make-product 
           (deriv (multiplier exp) var)
           (multiplicand exp))))
        ((exponentiation? exp)
         (make-product
            (make-product
                (exponent exp)
                (make-exponentiation (base exp)
                                     (make-sum (exponent exp) -1)))
            (deriv (base exp) var)))
        (else (error "unknown expression type: DERIV" exp))))

(display (deriv '(+ x 3) 'x))