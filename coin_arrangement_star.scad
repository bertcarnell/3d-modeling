// Parametric Star Coin Mounting Plate
// 5 Quarters at outer points, 5 distinct coins at inner corners

$fn = 100; // Smoothness of circles

// --- Plate Dimensions ---
r_outer = 80; // Radius to the outer points
r_inner = 35;  // Radius to the inner valleys
plate_thickness = 4;
recess_depth = 3; // Depth of coin recesses

// Module to create a 2D 5-pointed star path
module star_2d(r_out, r_in) {
    points = [
        for (i = [0:9]) 
            let (
                r = (i % 2 == 0) ? r_out : r_in,
                angle = 90 - (i * 36)
            )
            [r * cos(angle), r * sin(angle)]
    ];
    polygon(points);
}

// 1. Base Plate: Extruded 5-pointed star
difference() {
    linear_extrude(height = plate_thickness) {
        star_2d(r_outer, r_inner);
    }
    translate([0, 0, -1])
    linear_extrude(height = plate_thickness + 2) {
        star_2d(r_outer - 7, r_inner - 7);
    }
}