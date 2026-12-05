# Tata Game 3D Runtime

## Current prototype

The built-in 3D runtime is a Godot 4.5.1 Node3D scene selected when an installed package declares `content_type: "3d"`. It reads only the package's JSON data and builds the scene with Core-owned code.

### City Driver 3D sample

- Low-poly road, ground, lane markings, roadside barriers, and seeded buildings.
- Simple controllable car with follow camera and collision body.
- Touch controls for steering, accelerator, and brake; keyboard controls for desktop testing.
- Three graphics presets: Low (no real-time shadows), Medium (shadows), High (shadows, stronger ambient light, and distance fog).
- Offline play. No network service or external asset download.

### Compatibility and limitations

- Game packs remain declarative; imported GDScript/native code is not executed.
- The current 3D runtime is a prototype with a single road-course sample, not an open-world driving engine.
- The quality presets are initial device-friendly settings and need profiling on physical Android hardware.
- The sample package is built as a separate `.tata-game` artifact by GitHub Actions.
