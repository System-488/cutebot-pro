# Instructions for agents

This repository is a System 488 package: a robot built on the ELECFREAKS Cutebot Pro, with the cages that were designed for it. system488.org is built from it: each folder below with a `system488.yaml` becomes a page. The format is [package-format.md](https://github.com/System-488/system488-spec/blob/main/packages/package-format.md) in the specification.

## Layout

| Path | What |
|---|---|
| `system488.yaml` | The package manifest |
| `builds/<name>/` | A whole robot: `system488.yaml` (what to buy and print), `README.md` (its page), `assembly/` (each piece in place) |
| `parts/<item>/` | One part each: `system488.yaml`, `README.md` (its page), `DESIGN.md`, `src/`, `stl/` (prints), `assembly/` (each piece in place, for the 3D view) |
| `kits/<name>/` | The page about the kit a robot starts from |
| `bought/microbit-v2/` | A stand-in model of the micro:bit, drawn from its published dimensions |
| `lib/lego.scad` | Pin holes and axle holes, from Technic.scad (`lib/Technic.scad/`, MIT) |
| `lib/caster_post.scad` | The ball caster and its post, from the geared gripper |

## When you change something

1. Change the source, never an STL by hand.
2. Make the STLs again: `uv run https://system488.org/tools/render.py parts/cute-cage` (needs OpenSCAD 2026 or later).
3. Update `DESIGN.md` with what changed and why, and `README.md` and `system488.yaml` if what a builder sees changed.
4. Check that the site can import it: `uv run https://system488.org/tools/check.py`.

Write for builders: generic names for generic hardware (friction pin, axle, pin hole, grid unit), numbers with units.
