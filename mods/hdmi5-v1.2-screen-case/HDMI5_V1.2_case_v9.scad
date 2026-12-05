// v9 (2026-12-05): based on v6 (the printed version). Supersedes v8 (v8's 3 mm bigger cable path is NOT used).
//  1. Flex-cable relief: the LCD/touch flex cables wrap round the bottom long edge of the panel and were pinched by the
//     inner wall (wall at ~75.8 mm board-local, panel edge at 76.1). The wall is relieved to 77.0 (about 1 mm clearance
//     past the panel edge, 1.7 mm wall left) from just behind the front lip to the PCB (lz -7.6..-1.0), along lx 4..117.
//     The outside of the case is unchanged.
//  2. Pin-hole in the LEFT side closed (end of the old Formbot cable slot; the v2 fill stopped 0.02 mm short).
// Formbot Marathon HDMI5 case shell (Case_A) - version 2 for the BTT HDMI5 V1.2       (Claude, 2026-11-24)
// - Left-side cable slot (made for the V1.1's side connectors) is FILLED.
// - Cable window cut through the rounded pad in the CENTRE of the mounting face (into the frame hole).
// - The V1.2's right-angle plugs (~30.3 mm behind the board, top-right) get a pocket, and a channel runs
//   left to the centre window (large cable bend). Where the pocket/channel go past the back panel a
//   closed HOOD (2.2 mm wall) is added on the outside, so the back stays sealed.
// Units mm. Coordinates = Formbot assembly: X right, Y up (Y+ face = mounting face with the pad), Z toward the viewer.
// Board-local frame: lx 0..121 left->right, ly 0..76 top->bottom, lz behind the board (board back ~ +2.9).

M = [[1, 0,      0,     -60.52],      // board-local -> assembly
     [0,-0.866,  0.5,    75.93],
     [0,-0.5,   -0.866,  32.70],
     [0, 0,      0,      1    ]];

// ---------- parameters ----------
// plug pocket (board-local): right ~46 mm of the board, top 3..26 mm, from just behind the board to lz 35
plug_lx = [95, 120.5]; plug_ly = [9, 60];  plug_lz = [3.5, 37];   // plugs on the RIGHT short edge, ~13..49 mm down from the top edge
// channel from the plugs to the centre window
chan_lx = [44, 100];  chan_ly = [3, 30];  chan_lz = [8, 32];     // cable channel up to the centre window
hood_wall = 2.2; round_r = 4.7; ramp = 10;   // round_r = outside radius of the bulge; ramp = the bottom ramps up into the bulge over ~10 mm
// centre window in the pad (assembly coords). Pad = X -23.5..23.5, Z 4.1..41.0 at Y 95.8; cavity Z 2.3..31.0
win_x = [-19.5, 19.5]; win_z = [6, 29]; win_y = [70, 100]; win_r = 4;
// left slot fill, in the slot's own frame: x, u = (0,-0.866,-0.5).p, v = (0,0.5,-0.866).p
slot_x = [-81.64, -76.7]; slot_u = [-58.0, -16.5]; slot_v = [5.0, 21.0];
// back-panel inner face: n = (0, sin8, -cos8), inner face at n.p = 11.1 (outer 13.1)
back_n_off = 10.9;   max_y = 93.6;     // hood never rises above the mounting face (Y 93.8)

module case_original() { import("Formbot_HDMI5_Case_A_original - eBom-FreeParts-1.STL", convexity = 10); }

module lbox(lx, ly, lz, grow = 0, r = 0) {      // box in board-local coords, optional rounded edges (radius r)
  sx = lx[1]-lx[0]+2*grow; sy = ly[1]-ly[0]+2*grow; sz = lz[1]-lz[0]+grow;
  multmatrix(M) translate([lx[0]-grow, ly[0]-grow, lz[0]])
    if (r <= 0) cube([sx, sy, sz]);
    else translate([r, r, r]) minkowski() { cube([sx-2*r, sy-2*r, sz-2*r]); sphere(r = r, $fn = 24); }
}
module cavity() { hull() { lbox(plug_lx, plug_ly, plug_lz, 0, 2.5); lbox(chan_lx, chan_ly, chan_lz, 0, 2.5); cavity_patch(); } }
module outside_back() {                          // half-space n.p >= back_n_off, and below the mounting face
  a = 8;                                          // degrees; n = (0, sin a, -cos a)
  intersection() {
    rotate([a, 0, 0]) translate([-200, -200, -back_n_off - 400]) cube([400, 400, 400]);   // z' <= -back_n_off  <=> n.p >= back_n_off
    translate([-200, -200, -200]) cube([400, 200 + max_y, 400]);
  }
}
module hood_solid() { intersection() { hull() { lbox(plug_lx, plug_ly, plug_lz, hood_wall, round_r); lbox(chan_lx, chan_ly, chan_lz, hood_wall, round_r); hood_patch(); } outside_back(); } }
module slot_fill() {
  // columns: x-axis, u-axis, v-axis (orthonormal)
  multmatrix([[1,0,0,0],[0,-0.866,0.5,0],[0,-0.5,-0.866,0],[0,0,0,1]]) {
    translate([slot_x[0], slot_u[0], slot_v[0]]) cube([slot_x[1]-slot_x[0], slot_u[1]-slot_u[0], slot_v[1]-slot_v[0]]);
    translate([-81.8, -59.5, slot_v[0]]) cube([2.2, 3.0, slot_v[1]-slot_v[0]]);   // v8: plug the end of the old slot (wall only)
  }
}
module centre_window() {
  translate([0, win_y[0], 0]) rotate([-90, 0, 0])
    linear_extrude(height = win_y[1] - win_y[0])
      offset(r = win_r) offset(delta = -win_r)
        translate([win_x[0], -win_z[1]]) square([win_x[1]-win_x[0], win_z[1]-win_z[0]]);
}


// ---- zip-tie anchor (Formbot) removed: arched bridge inside + 2 slots in the back, X -5..5, Y 41..59 ----
zip_box_x = [-6, 6]; zip_box_y = [40, 60];
module back_slab(lo, hi) {           // region with lo <= n.p <= hi  (n = back-panel outward normal, 8 deg)
  rotate([8, 0, 0]) translate([-300, -300, -hi]) cube([600, 600, hi - lo]);
}
module zip_box() { translate([zip_box_x[0], zip_box_y[0], -100]) cube([zip_box_x[1]-zip_box_x[0], zip_box_y[1]-zip_box_y[0], 200]); }
module zip_remove() { intersection() { zip_box(); back_slab(-5, 11.05); } }   // the hump inside the case
module zip_fill()   { intersection() { zip_box(); back_slab(10.9, 13.08); } } // close the two slots flush
// patches lying on the back panel, used to ramp the bulge (outside) and the pocket (inside) up from the floor
module footprint(grow) { lbox([chan_lx[0], plug_lx[1]], [chan_ly[0], plug_ly[1]], [-30, 90], grow); }
module hood_patch()   { intersection() { hull() { lbox(plug_lx, plug_ly, [-30, 90], hood_wall + ramp); lbox(chan_lx, chan_ly, [-30, 90], hood_wall + ramp); } back_slab(12.9, 13.08); lbox([0, 123.7], [chan_ly[0] - hood_wall, 80], [-30, 90]); } }
module cavity_patch() { intersection() { hull() { lbox(plug_lx, plug_ly, [-30, 90], ramp); lbox(chan_lx, chan_ly, [-30, 90], ramp); } back_slab(10.6, 10.8); lbox([0, 121.5], [chan_ly[0], 76], [-30, 90]); } }   // stays inside the inner walls (X <= 61), no ramp toward the top block
// ---- v6 (2026-11-27): counterbores for the 2 frame-mounting screws (M3, ~8 mm long) ----
// holes at X +/-55, Z 22.5, axis along Y, through a 5 mm boss (Y 88.8..93.8) + 2 mm pad stand-off.
// Counterbore from the inside: dia 6.5, 3 mm deep -> 2 mm left under the head, ~4 mm thread into the frame.
cb_x = [-55, 55]; cb_z = 22.5; cb_d = 6.5; cb_floor_y = 91.8;
module counterbores() { for (x = cb_x) translate([x, cb_floor_y - 6, cb_z]) rotate([-90, 0, 0]) cylinder(d = cb_d, h = 6, $fn = 48); }

// ---- v7 (2026-11-28): lighten the mounting block ----
pk_floor_y = 88.8;            // keeps 5 mm (88.8..93.8) at the mounting face
pk_y0 = 78;                   // start below the block's inner face (81.8) so the pocket opens fully
pk_z = [4.5, 29];             // stays 2 mm inside the case shell walls (cavity Z 2.3..31)
pk_x_in = 22;                 // 2.5 mm wall beside the centre window (X +/-19.5)
pk_x_out = 46;                // stops short of the screw bosses at X +/-55 (counterbore d 6.5)
rib_x = 34; rib_t = 2;        // one rib in each pocket
module lighten_pockets() {
  for (s = [-1, 1]) difference() {
    translate([s > 0 ? pk_x_in : -pk_x_out, pk_y0, pk_z[0]]) cube([pk_x_out - pk_x_in, pk_floor_y - pk_y0, pk_z[1] - pk_z[0]]);
    translate([s * rib_x - rib_t / 2, pk_y0 - 1, pk_z[0] - 1]) cube([rib_t, pk_floor_y - pk_y0 + 2, pk_z[1] - pk_z[0] + 2]);
  }
}
// v9 flex-cable relief, board-local [lx0,lx1], [ly0,ly1], [lz0,lz1]
fpc_lx = [4, 117]; fpc_ly = [74, 77.0]; fpc_lz = [-7.6, -1.0];
lighten = false;   // true = v7 weight-saving pockets in the mounting block
show = "part";   // "part" | "cutters"
if (show == "part") {
  difference() {
    union() { case_original(); intersection() { slot_fill(); hull() case_original(); } zip_fill(); hood_solid(); }
    cavity();
    zip_remove();
    centre_window();
    counterbores();
    if (lighten) lighten_pockets();
    lbox(fpc_lx, fpc_ly, fpc_lz);   // v9 flex-cable relief
  }
} else if (show == "cutters") {
  %case_original();
  color("red") cavity(); color("blue") centre_window(); color("green") slot_fill(); color("orange") hood_solid(); color("purple") lighten_pockets();
}
