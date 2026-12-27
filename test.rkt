#lang racket

(require pict3d
         "main.rkt")

(current-pict3d-width 800)
(current-pict3d-height 600)
(current-pict3d-background (rgba "black"))
(current-pict3d-z-far 2000.0)

(define sky
  (starfield 12345 5000 1000.0))

(combine
 sky
 (basis 'camera
        (point-at origin (dir 0 0 1))))
