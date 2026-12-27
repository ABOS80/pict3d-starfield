#lang info

(define collection "pict3d-starfield")

(define deps
  '("base"
    "pict3d"))

(define pkg-desc
  "Procedural starfields for Pict3D")

(define build-deps
  '("scribble-lib"
    "racket-doc"))

(define scribblings
  '(("starfield.scrbl" () ("Graphics"))))

(define version "1.0")

(define pkg-authors '(ABOS80))
