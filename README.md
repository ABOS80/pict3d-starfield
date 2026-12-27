# Pict3D Starfield

A lightweight Racket library for generating procedural starfields in Pict3D, intended for space simulations and 3D games.

## Features

- Randomly distributed stars on a spherical surface.
- Variation in star size, color and brightness.
- Reproducible starfields using a random seed.
- Optimized static geometry using Pict3D's `freeze`.
- No textures or additional graphics libraries required.

## Installation

```bash
raco pkg install https://github.com/ABOS80/pict3d-starfield.git
```

## Usage

```racket
(require pict3d pict3d-starfield)

(define sky (starfield 12345 5000 1000.0))
```

### Parameters

`(starfield seed count radius)`

| Parameter | Description |
|---|---|
| `seed` | Seed for the random number generator. |
| `count` | Number of stars to generate. |
| `radius` | Radius of the spherical starfield. |

The same parameters generate the same starfield.

## Example

```racket
#lang racket

(require pict3d
         pict3d-starfield)

(current-pict3d-background (rgba "black"))
(current-pict3d-z-far 2000.0)

(define sky (starfield 12345 5000 1000.0))

(combine
 sky
 (basis 'camera
        (point-at origin (dir 0 0 1))))
```

## Using the starfield in a moving scene

To simulate distant stars, move the starfield with the camera position without applying the camera rotation.

```racket
(move sky (pos- camera-position origin))
```

Generate the starfield once and reuse it during

## Made by and with
Me and ChatGPT!
