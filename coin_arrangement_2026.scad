// Parametric Circular Mounting Plate with Star-Positioned Coins
// Base is a circular disc. Coin centers lie exactly on star vertices.

$fn = 100; // Smoothness of circles

// --- Plate & Star Geometry Dimensions ---
plate_radius    = 105; // Radius of the main circular base plate
r_outer_star    = 80; // Distance from center to outer star points
r_inner_star    = 35;  // Distance from center to inner star valleys

plate_thickness = 4;   // Total thickness of the plate
recess_depth    = 3;   // Depth of coin cutouts

// --- Coin Diameters (US Mint Standard + 0.5mm 3D printing tolerance) ---
d_penny   = 19.05 + 0.5;
d_nickel  = 21.21 + 0.5;
d_dime    = 17.91 + 0.5;
d_quarter = 24.26 + 0.5;
d_half    = 30.61 + 0.5;
d_dollar  = 26.50 + 0.5; // Change to 38.1 + 0.5 for Eisenhower dollars

// --- Inner Corner Coin Assignment (Clockwise starting at ~54°) ---
inner_coins = [
    d_penny,   // Top-Right Inner Corner
    d_nickel,  // Bottom-Right Inner Corner
    d_dime,    // Bottom Inner Corner
    d_half,    // Bottom-Left Inner Corner
    d_dollar   // Top-Left Inner Corner
];

// --- Main Render ---
difference() {
    // 1. Base Plate: Circular Disc
    cylinder(r = plate_radius, h = plate_thickness, center = false);
    
    // 2. Outer Point Coin Cutouts (5 Quarters)
    // Centers are placed directly on the outer vertices (r = r_outer_star)
    for (i = [0:4]) {
        angle = 90 - (i * 72); // Top point starts at 90° (12 o'clock)
        
        rotate([0, 0, angle])
            translate([r_outer_star, 0, plate_thickness - recess_depth])
                cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    }
    
    // 3. Inner Valley Coin Cutouts ($0.01, $0.05, $0.10, $0.50, $1.00)
    // Centers are placed directly on the inner vertices (r = r_inner_star)
    for (i = [0:4]) {
        angle = 54 - (i * 72); // First inner valley is at 54°
        
        rotate([0, 0, angle])
            translate([r_inner_star, 0, plate_thickness - recess_depth])
                cylinder(r = inner_coins[i] / 2, h = recess_depth + 1, center = false);
    }
}
