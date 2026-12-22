# ASCII Shapes

A collection of 3D rotating ASCII objects rendered entirely in terminal, written in C. (By AI)

This project builds off of the famous donut.c math by Andy Sloane, expanding the fixed-point 3D projection logic to render multiple distinct rotating geometries, including a cube, sphere, octahedron, and the original donut.

## Features

- Fully independent 3D rotations calculated via integer fixed-point math.
- Pseudo-3D shading calculated from dot products against normal vectors.
- A unified binary that can render each shape individually.
- Built-in `tmux` integration that splits your terminal and renders all four shapes simultaneously in a 2x2 grid.
- Cursor hiding and alternate screen buffer support for a clean, ghost-free terminal experience.

## Building

A `Makefile` is not required; the single C file can be compiled directly with `gcc`:

```bash
gcc shapes_all.c -o shapes -lm
```

*(Note: The `-lm` flag is technically included for standard math libraries, though the core rendering logic relies on bitwise fixed-point math).*

## Usage

Run the binary and pass the name of the shape you wish to render:

```bash
./shapes cube
./shapes donut
./shapes sphere
./shapes octahedron
```

To exit a shape, simply press `Ctrl+C`.

### The 4-Way Tmux Grid

If you have `tmux` installed on your system, you can use the built-in tmux launcher to spawn a background session containing all four shapes spinning side-by-side:

```bash
# Launch the 4-pane tmux session in the background
./shapes tmux

# Attach to the session to view the animations
tmux attach -t ascii_shapes
```

To close the tmux session, you can detach (`Ctrl+b`, `d`) and kill it:
```bash
tmux kill-session -t ascii_shapes
```

## How It Works

The core rendering engine uses a 2D text buffer (`b`) and a Z-buffer (`z`). 

Instead of relying on floating point math, angles and trigonometry are pre-scaled and manipulated using bitwise shifts. 
For example, sine and cosine operations are represented as integers and updated iteratively using rotation matrices (the `R` macro) to compute the next frame's coordinates.

Each shape defines its geometry differently:
- **Donut:** Uses two nested angular loops (theta and phi) to form a torus.
- **Cube:** Defines a UV grid and iterates over 6 distinct flat planes.
- **Octahedron:** Uses a UV grid iterating over 8 triangular faces defined by sign matrices.
- **Sphere:** Calculates normalized vectors mapped to a pulsing radius, with an independently orbiting pseudo-light source for dynamic ASCII shading.

## Credits

Math and inspiration derived from [donut.c by a1k0n](https://www.a1k0n.net/2011/07/20/donut-math.html).
