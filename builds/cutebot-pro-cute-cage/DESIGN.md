# Cutebot Pro with the Cute Cage: design

## What it is for

A robot you can buy ready-made, with somewhere to attach things. The cage in the drawing is the Cute Cage as one print.

## Measurements it depends on

The robot's model is built from our own measurements, because no CAD for it is published:

| What | From |
|---|---|
| Outline of the lower deck, and where its parts are | The maker's top-view picture, which fits the 8 mm grid to 0.03 mm |
| Heights: lower deck 20.1 mm, battery box 58.6 mm, micro:bit 67.3 mm | Two laser scans, November 2026 |
| The upper deck, and everything under it | Photos |

Every boss on the robot is on the 8 mm grid, and that is what makes the cage possible. The cage's own sizes are in [its design notes](../../parts/cute-cage/DESIGN.md).

## How the files are made

`assembly/` was exported from `cutebots/` in [League-Robotics/cad-cam-models](https://github.com/League-Robotics/cad-cam-models/tree/main/cutebots), where the robot's model and the scans are. The micro:bit is ours, from [bought/microbit-v2](../../bought/microbit-v2/), put in place by `src/microbit_in_place.scad`.

## Prompts

The prompts were not saved.

## Open

- The program, a total cost and a print time.
- The part page lists the cage as 13 pieces, and this build uses it as a single print. The single print's file is not in this repository yet.
