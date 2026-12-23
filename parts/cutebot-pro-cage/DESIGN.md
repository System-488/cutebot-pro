# Cutebot Pro cage: design

A cage around the ELECFREAKS Cutebot Pro. It gives the robot flat pin-hole surfaces on the top, the sides, the front and the back, and a front mount for a ball caster or a gripper.

## Measurements, constraints and history

These are the notes the designer kept at the top of the source, as written. They quote what was asked for.

`src/cutebot_cage.scad`:

```text
LEGO cage round the Elecfreaks Cutebot Pro, from the laser scan of
2026-11-04: our own scan notes
(features.json there wins if anything here disagrees).

The user's brief (2026-11-04): printed LEGO-compatible parts, several
prints, screwed to the robot's bosses through half-height cells (nothing
directly above a boss), working round the lights, the battery and the
micro:bit; a front mount for the LEGO ball caster (the robot's own casters
come off) and grippers; fenders round the wheels.
v2, after the first draft ("very spare"): the area over the wheels is a
flat LEGO grid, not round fenders; large flat surfaces, horizontal and
vertical, to attach things to; the battery stays exposed, so the
batteries are easy to change; and make use of the grid fit below.
v3 (same day): "extend it around the front of the robot; we don't really
need to see the front of the micro:bit": a full-width front wall, sides
and a deck in front of the micro:bit close the frame into a ring.

The grid fit: every boss and hole on the robot is on one 8 mm grid, and
the two decks are 15.9 apart, two units. So the whole cage is one 3D grid
of cells (i, j, k), centred on x = 8 i, y = 8 j, z = 24 + 8 k: k = 0 is a
plate lying on the lower deck, k = 2 one on the upper deck (39.9, 0.1
under the grid), and every part pins to its neighbours on that grid. The
lower front lobes, the upper rails, the bulkheads, skirts and decks are
one frame. z = 24 (k = 0) is also the ball caster's pin row with its ball
on the ground, and the row the 9 g gripper frame's back wall pinned into.

The pieces (18 prints; _l / _r are mirror pairs; every cell has a Part
Designer hole, edges alternate as the hole-grid rule):
  nose      5 x 2 on the lower deck, M3 into B2 / B3 (+-8, 80); its front
            face pins into the front wall's bottom row (5 pins)
  fwall     front wall, the full width (17 x 5, y = 92 ... 100, k = 0 ...
            4), 6 ahead of the PCB's tip: the caster pins into its bottom
            row at x = +-8, the 9 g gripper frame into the same row (the
            old tab's 5); windows (1 x 2 cells) in front of the headlights
  fside     the sides of the front (x = -68 ... -60, y = 44 ... 92, k = 0 ...
            4), from the front bulkhead to the front wall
  fdeck     the front deck, full width (17 x 7, y = 44 ... 100, k = 5), with
            an opening over the micro:bit (x = +-28, y = 44 ... 60), so it
            still lifts out; a 2.5 hex key reaches the lower deck's four
            screws through the deck's holes (every screw is on the grid)
  lobe      on the front lobe, M3 into B1 / B4 (+-32, 64), notched round
            the micro:bit connector's end (~10 tall at |x| 26 ... 28.5);
            its back face pins into the front bulkhead's bottom row
  rail      2 x 7 on the upper deck, M3 into L3 L5 / R3 R5, through holes
            over the deck's pin holes, recesses over the battery holder's
            screw heads
  wall      on the rail's outer column, 2 high (k = 3, 4), under the deck
  front     bulkhead 5 wide x 5 high, in front of the wheel (y = 36 ... 44,
            x = -68 ... -28, k = 0 ... 4): a forward-facing grid
  skirt     9 long x 4 high outside the wheel (x = -68 ... -60, k = 1 ... 4),
            5 clear of the tyre: a sideways-facing grid
  deck      6 x 11 over the wheel (x = -68 ... -20, y = -44 ... 44, k = 5,
            9 over the tyre): the big flat top
  rear      bulkhead the full width behind the robot (17 x 4, y = -44 ... -36,
            k = 1 ... 4): a rear-facing grid
Rear bulkhead, skirts, front sides and front wall make a closed ring.
The middle, x = -20 ... 20 over the battery (battery x -7.75 ... 10.5,
top 58.8), is open from the upper deck up, and the rail screws are in the
open too.

Screw cells: M3 (assumed; the user's nose bosses were M3, 2026-10-28), a
3.4 hole through a floor 4 up from the plate's bottom face (half height),
a 7.2 pocket above for the head and the key, a 7.2 x 1.8 recess below for
the insert's flange. M3 x 6.

Robot frame (as the scan): +x the robot's right, +y forward, +z up from the
ground, mm.

part: "all" (pieces, robot, caster, pins, screws), a piece in place (names
in `pieces`), "robot", "caster", "pins", "screws", "clash" (pieces and
caster against the robot stand-in: empty = clear), "print_<piece>" (on the bed).
```

## How the files are made

Every STL is exported from the source with the settings in the `model` blocks of `system488.yaml`:

```bash
uv run https://system488.org/tools/render.py parts/cutebot-pro-cage
```

## Prompts

The prompts were not saved separately. What was asked for is in the notes above.

Moved here from [League-Robotics/cad-cam-models](https://github.com/League-Robotics/cad-cam-models) on 23 December 2026.
