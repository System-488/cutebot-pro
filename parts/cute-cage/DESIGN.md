# Cute Cage: design

A lighter cage for the ELECFREAKS Cutebot Pro. A frame at the front, flat pin-hole decks over the wheels, and the battery and micro:bit left open. 13 prints.

## Measurements, constraints and history

These are the notes the designer kept at the top of the source, as written. They quote what was asked for.

`src/cute_cage.scad`:

```text
The Cute Cage: the second, lighter LEGO cage round the Elecfreaks Cutebot
Pro, modelled 2026-12-11 from photos of the printed cage (photos.home
project "cute-cage", 4 photos) on the grid of the first cage
(cutebot_cage.scad), whose plate maker, nose, robot stand-in and caster it
uses. Sizes are hole counts from the photos, placed on the robot's 8 mm
grid (see cutebot_cage.scad); they are not measured from the prints.

Grid: cell (i, j, k) is centred on x = 8 i, y = 8 j, z = 24 + 8 k (k = 0 a
plate lying on the lower deck; k = 2 one on the upper deck).

The pieces (13 prints, 8 designs; each _l / _r pair is symmetric across
x, so the right one is the same print as the left):
  nose      the first cage's nose: 5 x 2 on the lower deck, M3 into the
            front bosses (+-8, 80); the EV3 caster pins into its front face
  crossbar  13 x 1 on the lower deck at y = 64 (j = 8, k = 0), M3 into the
            side bosses (+-32, 64); its ends reach past the deck and carry
            the side frames; open in the middle over the robot's header
  side      a sideways grid ahead of each wheel (i = -+6, j = 4 ... 8,
            k = 0 ... 3, and j = 3 at k = 3 over the tyre); its front column
            (j = 8) is the corner post, standing on the crossbar's end
  fbar      the front bar, 11 x 3 (i = -5 ... 5, j = 8, k = 2 ... 4), in front of
            the micro:bit, pinned at its ends into the corner posts and the
            side rails; a one-cell gap under it shows the crossbar's screws
  rail      side rail, 1 x 12 along the top (i = -+6, j = -3 ... 8, k = 4)
  plate     3 x 9 on top over the wheel (i = -5 ... -3, j = -3 ... 5, k = 4)
  beam      1 x 9 beside the battery (i = -2, j = -3 ... 5, k = 4)
  riser     1 x 7 on the upper deck (i = -2, j = -3 ... 3, k = 2) with two
            posts (j = +-1, k = 3) up to the beam; M3 at j = +-3, the robot's
            own screw places (+-16, +-24), whose screws it replaces;
            recesses over the bosses at j = +-1
Top layer, x: rail | plate | beam | the battery, open | beam | plate | rail.
Pins: the rails, plates and beams side by side along x (even j); rail
onto the side frame and beam onto the riser posts, vertical; the front bar
into post and rail along x; the post onto the crossbar's end, vertical.

Not seen in the photos, so chosen here: the riser's posts (j = +-1) and its
screws' places (the photo shows one screw at the riser's rear end); the
crossbar's opening (a 1.6 front strip over i = -1 ... 1).

Clearances (from the scan): the top layer is 0.8 over the tyres (top
z 51.0, the layer's bottom 51.8).

part: "all", a piece in place (names in `pieces`), "robot", "caster",
"pins", "screws", "clash", "print_<piece>" (on the bed).
```

## How the files are made

Every STL is exported from the source with the settings in the `model` blocks of `system488.yaml`:

```bash
uv run https://system488.org/tools/render.py parts/cute-cage
```

## Prompts

The prompts were not saved separately. What was asked for is in the notes above.

Moved here from [League-Robotics/cad-cam-models](https://github.com/League-Robotics/cad-cam-models) on 23 December 2026.
