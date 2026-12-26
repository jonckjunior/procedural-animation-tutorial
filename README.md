# Procedural Animation with Verlet Physics in PICO-8

A tutorial exploring procedural animation using Verlet integration for stable, natural-looking movement without complex force calculations.

<img width="3456" height="2168" alt="spider_moving" src="https://github.com/user-attachments/assets/b758beac-68de-4733-be30-54e2071003fe" />


## Key Concepts

### Verlet vs Euler Integration
- **Euler**: Uses velocity and acceleration to predict movement. Intuitive but prone to drift and instability.
- **Verlet**: Uses previous position and current position to infer velocity. More stable, cheaper computationally, and handles constraints elegantly.

### Why Verlet?
- No need for complex force calculations
- Constraints can be solved by simply moving points to correct positions
- Naturally prevents overshooting and explosions
- Much better for games and procedural animation

## Constraints

The tutorial covers four constraint types:

1. **Distance**: Keeps two points at a fixed distance (rope, sticks)
2. **Pin**: Locks a point to a specific position
3. **Angular**: Limits rotation between three consecutive points (prevents self-crossing)
4. **Bend**: Keeps a knee on the correct side of its leg

## Tutorial Modules

Part 1:

- **tutorial_point**: Basic single-point Verlet simulation
- **tutorial_rope**: Distance constraints chained together
- **tutorial_spine**: Fixed head point with angular constraints
- **tutorial_stick**: Two-point rigid constraint with collisions

Part 2:

- **tutorial_leg**: A leg with its foot planted on the ground
- **tutorial_step**: The same leg, now taking steps to follow the body
- **tutorial_body**: The head and abdomen of the spider
- **tutorial_spider**: The final spider, with eight legs taking turns

The files in the root folder are the same as the ones in `tutorial_spider`.

Each module includes a `verlet.lua` library with core physics functions and a `.p8` PICO-8 cartridge demonstrating the concept.

## Files

- `verlet.lua`: Core Verlet integration and constraint resolution
- `leg.lua`: Creating, drawing and stepping a leg (part 2)
- `spider.lua`: The body, the legs and the controls of the spider (part 2)
- `euler.lua`: Reference Euler integration implementation (in point/stick tutorials)


Link to part 1: https://www.lexaloffle.com/bbs/?tid=154658

Link to part 2: https://www.lexaloffle.com/bbs/?tid=161280
