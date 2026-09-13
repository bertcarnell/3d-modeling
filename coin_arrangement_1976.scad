// Parametric Coin Mounting Plate 
// 13 Positions: 12 o'clock empty (for star), then coins cascading by size

$fn = 100; // Smoothness of circles

// --- Plate Dimensions ---
plate_radius = 105;
plate_thickness = 4;
recess_depth = 3; // How deep the coins sit in the plate
percent_radius = 0.80;

// --- Coin Diameters (US Mint Standard + 0.5mm tolerance for 3D printing) ---
d_penny   = 19.05 + 0.5;
d_nickel  = 21.21 + 0.5;
d_dime    = 17.91 + 0.5;
d_quarter = 24.26 + 0.5;
d_half    = 30.61 + 0.5;
d_dollar  = 38.1 + 0.5; 

// --- Layout Array ---
// 13 positions starting from 12 o'clock (0) moving clockwise.
// 0 = No coin cutout (Open space for your star)
coin_diameters = [
    0,          // 12:00 - Open Space for Star
    d_penny,    // 01:00 - $0.01
    d_nickel,   // 02:00 - $0.05
    d_dime,     // 03:00 - $0.10
    d_quarter,  // 04:00 - $0.25
    d_half,     // 05:00 - $0.50
    d_dollar,   // 06:00 - $1.00
    d_dollar,   // 07:00 - $1.00
    d_half,     // 08:00 - $0.50
    d_quarter,  // 09:00 - $0.25
    d_dime,     // 10:00 - $0.10
    d_nickel,   // 11:00 - $0.05
    d_penny     // 11:30 - $0.01
];

// --- Main Render ---
difference() {
    // Base Plate
    cylinder(r = plate_radius, h = plate_thickness, center = false);
    
    // Cutouts for Coins
    // 13 total slots, so each slot is 360 / 13 degrees apart
    for (i = [0 : 12]) {
        if (coin_diameters[i] > 0) {
            // Calculate angle starting from top (90 degrees) and moving clockwise (-)
            angle = 90 - (i * (360 / 13)); 
            
            rotate([0, 0, angle])
                translate([plate_radius * percent_radius, 0, plate_thickness - recess_depth])
                    cylinder(r = coin_diameters[i] / 2, h = recess_depth + 1, center = false);
        }
    }
}

