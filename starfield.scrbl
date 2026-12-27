#lang scribble/manual

@(require (for-label racket
                     pict3d
                     pict3d-starfield))

@title{Pict3D Starfield}

@author{Andreas Olsson}

@defmodule[pict3d-starfield]

A library for generating procedural starfields
for space simulations and 3D games using Pict3D.

@section{Procedures}

@defproc[(starfield [seed exact-nonnegative-integer?]
                    [count exact-nonnegative-integer?]
                    [radius (and/c real? positive?)])
         pict3d?]{

Generates a spherical starfield with randomly
distributed stars of varying colors, sizes and
brightness.

@itemlist[
 @item{@racket[seed] determines the random pattern.}
 @item{@racket[count] specifies the number of stars.}
 @item{@racket[radius] specifies the radius of the starfield.}
]

Using the same parameters produces the same starfield.

The generated geometry is optimized using @racket[freeze].

}

@section{Example}

@racketblock[
(require pict3d pict3d-starfield)

(current-pict3d-background (rgba "black"))
(current-pict3d-z-far 2000.0)

(define sky (starfield 12345 5000 1000.0))

(combine
 sky
 (basis 'camera
        (point-at origin (dir 0 0 1))))
]

@section{Moving camera}

To simulate distant stars, move the starfield
with the camera position without rotating it.

@racketblock[
(move sky (pos- camera-position origin))
]

Generate the starfield once and reuse it during
rendering for better performance.

@section{Rendering}

The starfield radius must be within the camera's
far clipping distance.

Small stars may exhibit visual flickering at
lower screen resolutions.
