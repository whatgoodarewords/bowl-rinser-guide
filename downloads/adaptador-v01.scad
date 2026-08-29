// Bowl-rinser actuator adapter v0.1
// Units: millimetres. Designed for a 170 mm bowl and a nominal 100 mm
// pressure-activated glass-rinser plate.
//
// This is intentionally a non-locking first-fit part: it simply rests on the
// rinser plate. Change only the dimensions below after measuring the hardware.

$fn = 128;

bowl_outer_diameter = 170;
adapter_outer_diameter = 166; // remains just inside the bowl's outside edge
rinser_plate_diameter = 100;
hub_outer_diameter = 92;      // gives 4 mm edge clearance on a 100 mm plate
spray_opening_diameter = 50;
part_height = 8;
spoke_count = 6;
spoke_width = 16;
pad_radial_length = 24;
pad_tangential_width = 30;
pad_corner_radius = 4;
spoke_start_radius = hub_outer_diameter / 2 - 2;
spoke_end_radius = adapter_outer_diameter / 2 - pad_radial_length + 3;

module rounded_box_2d(length, width, radius) {
    offset(r = radius)
        square([length - 2 * radius, width - 2 * radius], center = true);
}

module adapter_plan() {
    difference() {
        union() {
            // The hub presses evenly on the standard rinser actuator plate.
            circle(d = hub_outer_diameter);

            for (a = [0 : 360 / spoke_count : 359]) {
                rotate(a) {
                    // Open sectors between these spokes let spray and debris drain.
                    translate([(spoke_start_radius + spoke_end_radius) / 2, 0])
                        square([spoke_end_radius - spoke_start_radius, spoke_width], center = true);

                    // A broad pad supports bowl rims over a useful radial range.
                    translate([adapter_outer_diameter / 2 - pad_radial_length / 2, 0])
                        rounded_box_2d(
                            pad_radial_length,
                            pad_tangential_width,
                            pad_corner_radius
                        );
                }
            }
        }

        // Keeps the rinser jet unobstructed.
        circle(d = spray_opening_diameter);
    }
}

linear_extrude(height = part_height)
    adapter_plan();
