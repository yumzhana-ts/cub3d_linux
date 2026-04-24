# cub3D — Raycasting Engine in C

## Overview

**cub3D** is a graphical project inspired by early 3D games like *Wolfenstein 3D*, where the goal is to render a first-person view of a maze using a raycasting technique.

The project was built in C using the **MiniLibX** graphics library, with strict limitations on allowed functions. The main focus was not only on rendering, but on deeply understanding the mathematics behind raycasting and implementing core algorithms from scratch.

---

## Key Features

The engine renders a pseudo-3D environment based on a 2D map:

* First-person camera inside a maze
* Real-time movement using **W, A, S, D**
* Camera rotation using arrow keys
* Different wall textures depending on orientation (N/S/E/W)
* Custom floor and ceiling colors
* Smooth window management (minimize, focus, exit handling)
* Robust `.cub` file parsing with error handling

---

## Technical Constraints

The project was implemented under strict constraints:

* Low-level system calls only: `open`, `read`, `write`, etc.
* Memory management: `malloc`, `free`
* No high-level graphics engines
* Rendering done manually via **MiniLibX**
* Mathematical calculations using `<math.h>`

---

## Core Focus — Custom DDA Algorithm

The most important part of this project is the **manual implementation of the DDA (Digital Differential Analyzer) algorithm**, adapted for raycasting.

Instead of using a ready-made engine, I implemented ray traversal through a grid map from scratch.

### What makes this implementation interesting

Unlike the classic DDA used for drawing lines, this version is adapted for:

* Stepping through a **grid-based map**
* Detecting wall collisions
* Calculating **ray length and projection**
* Determining which wall face was hit (for correct texturing)

<img width="2382" height="848" alt="image (6)" src="https://github.com/user-attachments/assets/bd0566b4-eabf-4d06-b9c0-28f296d8617f" />


### How it works conceptually

For each vertical stripe on the screen:

1. A ray is cast from the player’s position at a specific angle
2. The algorithm calculates:

   * Distance to the next vertical grid line
   * Distance to the next horizontal grid line
3. The ray advances step-by-step to the closest intersection
4. The process repeats until a wall is hit
5. The distance is used to compute wall height (perspective projection)

This approach allows efficient rendering of a 3D-like scene using only 2D data.

<img width="2586" height="1280" alt="image (5)" src="https://github.com/user-attachments/assets/6c53babf-a4f6-4261-b48a-192b16de856e" />


---

## Example Map

```
111111
100101
101001
1100N1
111111
```

* `1` — wall
* `0` — empty space
* `N/S/E/W` — player spawn and orientation

---

## Parsing & Validation

The program reads a `.cub` file describing:

* Wall textures (North, South, East, West)
* Floor and ceiling colors (RGB)
* Map layout

Special attention was given to:

* Flexible parsing (handling spaces and ordering)
* Map validation (must be closed)
* Clear error handling with meaningful messages

---

## What I Learned

This project strengthened my understanding of:

* Computational geometry
* Raycasting and projection math
* Low-level graphics rendering
* Memory management in C
* Building complex systems under constraints

Most importantly, I learned how to **break down a visual problem into mathematical steps** and implement it from scratch.
