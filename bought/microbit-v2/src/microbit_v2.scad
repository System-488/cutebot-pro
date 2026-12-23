// BBC micro:bit V2, drawn from the dimensions in its published drawing (see DESIGN.md).
// A stand-in to design around, not a copy of the board: no artwork, and the
// smallest components are left out.
//
// Coordinates: seen from the front (the display side), the origin is the bottom-left
// corner. x to the right, y up from the edge connector, z = 0 on the front face and
// out toward you, so the back face is at z = -1.6.
part = "all";           // board | gold | parts | leds | all
$fn = 48;
eps = 0.01;

W = 51.6; H = 42; T = 1.6;
corner = 3;
rings = [4.21, 14.37, 25.8, 37.23, 47.39];      // the five big holes
ring_y = 6.86;
strips = [[1.02, 1], [7.39, 4], [17.55, 5], [28.97, 5], [40.41, 4], [50.6, 1]];   // [first one's x, how many]
strip_pitch = 1.27;
small_holes = [[1.54, 20.96], [50.06, 20.96]];
buttons = [[5.86, 20.96], [45.74, 20.96]];
led_x = 17.8; led_y = 12; led_pitch = 4;

module outline() difference() {
    offset(corner) offset(-corner) square([W, H]);
    // a notch under each big hole, for crocodile clips
    for (x = rings) polygon([[x - 1.9, -1], [x - 1.9, 0], [x - 1.1, 0.7], [x + 1.1, 0.7], [x + 1.9, 0], [x + 1.9, -1]]);
    for (x = rings) translate([x, ring_y]) circle(2);
    for (p = small_holes) translate(p) circle(0.5);
}

module board() translate([0, 0, -T]) linear_extrude(T) outline();

// contacts, both faces, and the touch pad on the front
module gold() {
    for (z = [0, -T - 0.05]) translate([0, 0, z]) linear_extrude(0.05) {
        for (x = rings) translate([x, ring_y]) difference() { circle(2.5); circle(2); }
        intersection() {
            outline();
            for (s = strips, i = [0 : s[1] - 1]) translate([s[0] + i * strip_pitch - 0.47, s[1] == 1 ? 2 : 0.27]) square([0.94, s[1] == 1 ? 2.8 : 5.07]);
        }
    }
    linear_extrude(0.05) hull() for (s = [-1, 1]) translate([25.8 + s * 1.9, 34]) circle(2.45);
}

// a component on the back: [x, y], size across and up, how far it stands off, turned by a
module on_back(p, size, h, a = 0) translate([p[0], p[1], -T - h]) rotate(a) translate([-size[0] / 2, -size[1] / 2, 0]) cube([size[0], size[1], h + eps]);

module button(p) translate(p) {
    translate([-3, -3, -eps]) cube([6, 6, 3.84]);
    cylinder(d = 3.5, h = 4.55);
}

module parts() {
    for (b = buttons) button(b);
    // USB socket, open at the top edge
    difference() {
        on_back([25.9, 39.57], [8, 4.86], 2.5);
        translate([25.9 - 3.4, H - 4, -T - 2.1]) cube([6.8, 5, 1.7]);
    }
    // reset button
    on_back([16.3, 38.87], [6, 6], 3.4);
    translate([16.3, 38.87, -T - 3.9]) cylinder(d = 3.5, h = 1);
    // battery socket: 5.5 deep, sloping away at its lower end, open at the top edge
    difference() {
        translate([7 - 3.95, 0, 0]) rotate([90, 0, 90]) linear_extrude(7.9)
            polygon([[41.55, -T + eps], [41.55, -T - 5.5], [35.5, -T - 5.5], [35.5, -T - 3.66], [33.95, -T - 2.8], [33.95, -T + eps]]);
        translate([7 - 3.1, 36.5, -T - 4.8]) cube([6.2, 6, 3.8]);
    }
    // speaker, its corners cut off
    translate([25.8, 21.75, -T - 3]) linear_extrude(3 + eps) intersection() { rotate(45) square(8.53, center = true); square(11.34, center = true); }
    on_back([39.6, 25.15], [7, 7], 0.85, 45);       // processor
    on_back([10.8, 24.26], [5, 5], 0.85, 45);       // USB chip
    on_back([33.4, 31.2], [3.4, 2.7], 1, 45);       // microphone
    on_back([46.1, 19.6], [3.2, 2.5], 0.8, 45);     // crystal
    on_back([42.7, 11.6], [2, 2], 1);               // accelerometer and compass
}

module leds() for (i = [0 : 4], j = [0 : 4]) translate([led_x + i * led_pitch - 0.4, led_y + j * led_pitch - 0.8, -eps]) cube([0.8, 1.6, 0.6]);

module microbit(part) {
    if (part == "board" || part == "all") color("#202024") board();
    if (part == "gold" || part == "all") color("#c9a227") gold();
    if (part == "parts" || part == "all") color("#5a5d63") parts();
    if (part == "leds" || part == "all") color("#e9e4d4") leds();
}
microbit(part);
