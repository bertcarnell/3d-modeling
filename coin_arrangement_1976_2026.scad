// Parametric Coin Mounting Plate 

// --- Plate Dimensions ---
$fn = 100;
plate_side = 200;
plate_thickness = 3;
recess_depth = 2;

// --- Coin Diameters (US Mint Standard + 0.5mm tolerance for 3D printing) ---
d_penny   = 19.05 + 0.5;
d_nickel  = 21.21 + 0.5;
d_dime    = 17.91 + 0.5;
d_quarter = 24.26 + 0.5;
d_half    = 30.61 + 0.5;
d_dollar  = 38.1 + 0.5;
d_dollar2  = 26.50 + 0.5;

x_line = [15+27+27-18, 15+27+27+18, 138, 178];
y_start = 15;
y_line = [15, 
          y_start + d_penny/2 + 2 + d_nickel/2, 
          y_start + d_penny/2 + 2 + d_nickel + 2 + d_dime/2, 
          y_start + d_penny/2 + 2 + d_nickel + 2 + d_dime + 2 + d_half/2, 
          y_start + d_penny/2 + 2 + d_nickel + 2 + d_dime + 2 + d_half + 2 + d_dollar/2, 
          y_start + d_penny/2 + 2 + d_nickel + 2 + d_dime + 2 + d_half + 2 + d_dollar + 2 + d_quarter/2, 
          y_start + d_penny/2 + 2 + d_nickel + 2 + d_dime + 2 + d_half + 2 + d_dollar + 2 + d_quarter + 2 + d_quarter/2];

// --- Layout Array ---
coin_diameters = [
    d_penny,
    d_nickel,
    d_dime,
    d_half
];

// --- Main Render ---
difference() {
    // Base Plate
    cube([plate_side, plate_side, plate_thickness]);
    
    // 0.01, 0.05, 0.10, 0.50
    for (j = [0 : 3]) {
        for (i = [0 : 3]) {
            translate([x_line[j], y_line[i], plate_thickness - recess_depth])
                cylinder(r = coin_diameters[i] / 2, h = recess_depth + 1, center = false);
        }
    }
    // dollars
    i = 4;
    translate([x_line[0], y_line[i], plate_thickness - recess_depth])
        cylinder(r = d_dollar2 / 2, h = recess_depth + 1, center = false);
    translate([x_line[1], y_line[i], plate_thickness - recess_depth])
        cylinder(r = d_dollar2 / 2, h = recess_depth + 1, center = false);
    translate([x_line[2], y_line[i], plate_thickness - recess_depth])
        cylinder(r = d_dollar / 2, h = recess_depth + 1, center = false);
    translate([x_line[3], y_line[i], plate_thickness - recess_depth])
        cylinder(r = d_dollar / 2, h = recess_depth + 1, center = false);
    
    translate([x_line[2]/2 + x_line[3]/2, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([x_line[2]/2 + x_line[3]/2, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);

    translate([15, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27+27, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27+27, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27+27+27, y_line[5], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
    translate([15+27+27+27+27, y_line[6], plate_thickness - recess_depth])
        cylinder(r = d_quarter / 2, h = recess_depth + 1, center = false);
        
    translate([x_line[1]/2 + x_line[2]/2 - 6, 100, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("1", size = 15);
    translate([x_line[1]/2 + x_line[2]/2 - 6, 80, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("9", size = 15);
    translate([x_line[1]/2 + x_line[2]/2 - 6, 60, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("7", size = 15);
    translate([x_line[1]/2 + x_line[2]/2 - 6, 40, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("6", size = 15);
    translate([20, 100, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("2", size = 15, size = 15);
    translate([20, 80, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("0", size = 15);
    translate([20, 60, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("2", size = 15);
    translate([20, 40, plate_thickness - recess_depth])
        linear_extrude(recess_depth + 1)
        text("6", size = 15);
}

