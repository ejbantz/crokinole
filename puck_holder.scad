// Crokinole Puck Holder - Clean Minimal Design
// Prints flat, no supports needed

// Puck dimensions (standard crokinole)
puck_diameter = 32;
puck_thickness = 9;

// Holder parameters
num_pucks = 6;
slot_depth = 12;
wall_thickness = 3;
slot_clearance = 1.5;
base_height = 4;
divider_width = 3;

// Calculated dimensions
slot_width = puck_thickness + slot_clearance;
total_width = num_pucks * slot_width + (num_pucks + 1) * divider_width + 2 * wall_thickness;
total_depth = puck_diameter/2 + wall_thickness * 2 + 6;
total_height = base_height + slot_depth;

// Smoothness
$fn = 100;

// 2D rounded rectangle
module rounded_rect(w, d, r) {
    offset(r) offset(-r) square([w, d]);
}

// Simple slot - just a rounded trough for the puck
module puck_slot(x_pos) {
    slot_r = puck_diameter/2 + slot_clearance/2;

    translate([x_pos + slot_width/2, total_depth/2 + 2, base_height + slot_depth]) {
        // Curved trough matching puck shape
        rotate([0, 90, 0])
            cylinder(r=slot_r, h=slot_width, center=true);

        // Extend up to clear the top
        translate([-slot_width/2, -slot_r, 0])
            cube([slot_width, slot_r * 2, slot_r]);
    }

    // Open the front for easy access
    translate([x_pos, -1, base_height])
        cube([slot_width, total_depth/2 + 1, total_height]);
}

// Complete holder - simple and clean
module holder() {
    difference() {
        // Main body - rounded rectangle
        translate([4, 4, 0])
        minkowski() {
            cube([total_width - 8, total_depth - 8, total_height - 1]);
            cylinder(r=4, h=1);
        }

        // Cut the puck slots
        for (i = [0:num_pucks-1]) {
            x = wall_thickness + divider_width + i * (slot_width + divider_width);
            puck_slot(x);
        }
    }
}

// Render
holder();

// Info
echo("=== Crokinole Puck Holder - Clean Design ===");
echo(str("Dimensions: ", total_width, " x ", total_depth, " x ", total_height, " mm"));
echo(str("Holds ", num_pucks, " pucks"));
