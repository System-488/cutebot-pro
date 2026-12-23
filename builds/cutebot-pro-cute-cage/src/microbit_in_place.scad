// The micro:bit where the Cutebot Pro holds it: standing in the edge connector,
// display to the front. Robot coordinates: x to the right, y forward, z up from the ground.
use <../../../bought/microbit-v2/src/microbit_v2.scad>
part = "board";
$fn = 48;
middle_y = 52.8;        // the middle of the connector's slot, and of the board
bottom_z = 25.3;        // 42 mm below the board's top edge, which the scans put at 67.3
// the board's x runs toward the robot's left, its y up and its z forward
multmatrix([[-1, 0, 0, 25.8], [0, 0, 1, middle_y + 0.8], [0, 1, 0, bottom_z], [0, 0, 0, 1]]) microbit(part);
