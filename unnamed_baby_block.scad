d = 34; // block side
si = 17;
su = 6;
thick = 1.5;
bottom_line = 8.5;
two_letter_start = 6;
one_letter_start = 10;
super_y_high = 26;
super_y_low = 2;
//fnt = "Stencil";
//fnt = "Arial Rounded MT Bold";
fnt = "Franklin Gothic Book";
$fn = 100;

difference() {
    cube([d, d, thick]);
    translate([one_letter_start, bottom_line, -1]) linear_extrude(3) {
        text("O", size = si, font = fnt);
    }
    translate([2, super_y_high, -1]) linear_extrude(3) {
        text("16", size = su, font = fnt);
    }
    translate([6, super_y_low, -1]) linear_extrude(3) {
        text("8", size = su, font = fnt);
    }
}
translate([3,3,0]) cube([10,0.5,thick]);
translate([3,6,0]) cube([10,0.5,thick]);
translate([6,27.5,0]) cube([10,0.5,thick]);
translate([0,16,0]) cube([30,1,thick]);

translate([d+2,0,0]) {
    difference() {
        cube([d, d, thick]);
        translate([one_letter_start, bottom_line, -1]) linear_extrude(3) {
            text("H", size = si, font = fnt);
        }
        translate([6, super_y_high, -1]) linear_extrude(3) {
            text("2", size =su, font = fnt);
        }
        translate([6, super_y_low, -1]) linear_extrude(3) {
            text("1", size = su, font = fnt);
        }
    }
}

translate([2*d+2*2,0,0]) {
    difference() {
        cube([d, d, thick]);
        translate([two_letter_start, bottom_line, -1]) linear_extrude(3) {
            text("He", size = si, font = fnt);
        }
        translate([2, super_y_high, -1]) linear_extrude(3) {
            text("4", size =su, font = fnt);
        }
        translate([2, super_y_low, -1]) linear_extrude(3) {
            text("2", size = su, font = fnt);
        }
    }
    translate([3,29,0]) cube([10,0.5,thick]);
    translate([27,10,0]) cube([1,20,thick]);
}

translate([0,d+2,0]) {
    difference() {
        cube([d, d, thick]);
        translate([one_letter_start, bottom_line, -1]) linear_extrude(3) {
            text("C", size = si, font = fnt);
        }
        translate([2, super_y_high, -1]) linear_extrude(3) {
            text("12", size =su, font = fnt);
        }
        translate([6, super_y_low, -1]) linear_extrude(3) {
            text("6", size = su, font = fnt);
        }
    }
    translate([6,3.5,0]) cube([10,0.5,thick]);
}

translate([d+2,d+2,0]) {
    difference() {
        cube([d, d, thick]);
        translate([one_letter_start, bottom_line, -1]) linear_extrude(3) {
            text("U", size = si, font = fnt);
        }
        translate([2, super_y_high, -1]) linear_extrude(3) {
            text("235", size =su, font = fnt);
        }
        translate([2, super_y_low, -1]) linear_extrude(3) {
            text("92", size = su, font = fnt);
        }
    }
    translate([1,5.5,0]) cube([7,0.5,thick]);
}

translate([2*d+2*2,d+2,0]) {
    difference() {
        cube([d, d, thick]);
        translate([two_letter_start, bottom_line, -1]) linear_extrude(3) {
            text("Pu", size = si, font = fnt);
        }
        translate([2, super_y_high, -1]) linear_extrude(3) {
            text("239", size =su, font = fnt);
        }
        translate([2, super_y_low, -1]) linear_extrude(3) {
            text("94", size = su, font = fnt);
        }
    }
    translate([0,19,0]) cube([20,1,thick]);
    translate([1,5.5,0]) cube([7,0.5,thick]);
    translate([12,29.5,0]) cube([7,0.5,thick]);
}
