#lang racket

(require pict3d)

(provide starfield)


;; Star colors

(define star-colors
  '("white"
    "white"
    "white"
    "aliceblue"
    "lightyellow"
    "lightsalmon"
    "lightblue"))


;; Random position on a sphere

(define (random-position radius)
  (let* ([a (* 2 pi (random))]
         [z (- (* 2 (random)) 1)]
         [r (sqrt (- 1 (* z z)))])

    (pos (* radius r (cos a))
         (* radius r (sin a))
         (* radius z))))


;; Create a random star

(define (make-star position radius)
  (let ([color (list-ref star-colors
                         (random (length star-colors)))]
        [brightness (+ 0.3 (* 5.0 (expt (random) 3)))]
        [size (* radius
                 (+ 0.0002 (* 0.002 (expt (random) 4))))])

    (with-emitted (emitted color brightness)
      (sphere position size))))


;; Generate starfield

(define (starfield seed count radius)
  (parameterize
      ([current-pseudo-random-generator
        (make-pseudo-random-generator)])

    (random-seed seed)

    (freeze
     (combine
      (for/list ([i (in-range count)])
        (make-star (random-position radius)
                   radius))))))
