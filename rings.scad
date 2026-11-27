$fn = 100;
od = 1*2.54*10;
id = 5/8*2.54*10;
tube_rad = (od/2 - id/2) / 2;
ring_rad_center = (od/2 + id/2) / 2;

rotate_extrude(convexity = 10)
    translate([ring_rad_center, 0, 0])
        circle(r = tube_rad);

        