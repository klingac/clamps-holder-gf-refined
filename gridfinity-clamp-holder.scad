// Gridfinity Clamp Holder
// A parametrized 1U Gridfinity base with an attached clamp holder

use <gridfinity-rebuilt-openscad/src/core/gridfinity-rebuilt-utility.scad>
use <gridfinity-rebuilt-openscad/src/core/gridfinity-rebuilt-holes.scad>
use <gridfinity-rebuilt-openscad/src/helpers/generic-helpers.scad>
use <rounded-rectangle-openscad.scad>

/* [Setup Parameters] */
$fa = 8;
$fs = 0.25;

/* [Grid Settings] */
// number of bases along x-axis
gridx = 1;
// number of bases along y-axis
gridy = 1;
// bin height in Gridfinity units (7mm each)
gridz = 3;

/* [Base Options] */
// determine what the variable "gridz" applies to based on your use case
gridz_define = 0; // [0:gridz is the height of bins in units of 7mm increments,1:gridz is the internal height in millimeters, 2:gridz is the overall external height of the bin in millimeters]
// how should the top lip act
style_lip = 0; //[0: Regular lip, 1:remove lip subtractively, 2: remove lip and retain height]
// snap gridz height to nearest 7mm increment
enable_zsnap = true;
// overrides internal block height of bin (for solid containers). Leave zero for default height. Units: mm
height_internal = 0;

/* [Hole Options] */
// only cut magnet/screw holes at the corners of the bin to save unnecessary print time
only_corners = false;
// Use gridfinity refined hole style. Not compatible with magnet_holes!
refined_holes = true;
// Base will have holes for 6mm Diameter x 2mm high magnets.
magnet_holes = false;
// Base will have holes for M3 screws.
screw_holes = false;
// Magnet holes will have crush ribs to hold the magnet.
crush_ribs = true;
// Magnet/Screw holes will have a chamfer to ease insertion.
chamfer_holes = true;
// Magnet/Screw holes will be printed so supports are not needed.
printable_hole_top = true;
// Enable "gridfinity-refined" thumbscrew hole in the center of each base
enable_thumbscrew = false;

/* [Clamp Holder Parameters] */
// Width of the clamp holder rectangle (X dimension)
clamp_width = gridy*42-1;
// Length of the clamp holder rectangle (Y dimension)
clamp_length = 10; // not used
// Height of the clamp holder (Z dimension)
clamp_height = 21.1;
// Radius for the top corners
corner_radius = 3;
// Wall thickness of the clamp holder
wall_thickness = 3.4;
// Position X offset from center of the base
position_x = 0;
// Position Y offset from center of the base
position_y = 0;

/* [Hidden] */
// Bundle the hole options
hole_options = bundle_hole_options(
    refined_holes, 
    magnet_holes, 
    screw_holes, 
    crush_ribs, 
    chamfer_holes, 
    printable_hole_top
);

// Simple clamp holder with rounded top
module clamp_holder(width, height, length, corner_radius, wall_thickness) {
    difference() {
        // Outer shape
        union() {
            // Main rectangular body
            cube([width, length, height - corner_radius]);
            
            // Top part with rounded corners
            translate([0, 0, height - corner_radius])
            linear_extrude(height = corner_radius)
            hull() {
                // Bottom corners
                square([width, 0.01]);
                square([0.01, length]);
                translate([width - 0.01, 0])
                square([0.01, length]);
                
                // Top corners with rounding
                translate([corner_radius, length])
                circle(r = corner_radius);
                
                translate([width - corner_radius, length])
                circle(r = corner_radius);
            }
        }
        
        // Inner hollow
        translate([wall_thickness, -0.1, wall_thickness])
        cube([
            width - 2*wall_thickness, 
            length + 0.2, 
            height
        ]);
    }
}

module clamp_holder2(width, height, length, corner_radius, wall_thickness) {
    rounded_rectangle(width, height, thinckness, corner_radius[0], corner_radius[1], corner_radius[2], corner_radius[3]);
}

// Main module for the clamp holder attachment
module clamp_holder_attachment() {
    // Get the calculated bin height
//    bin_height = height(gridz, gridz_define, style_lip, enable_zsnap);
    
    // Create the clamp holder on top of where the bin would be
//    translate([
//        position_x - clamp_width/2,
//        position_y - clamp_length/2,
//        bin_height + BASE_HEIGHT
//    ])
    clamp_holder2(
        clamp_width, 
        clamp_height, 
        clamp_length, 
        [corner_radius, 0,0 , corner_radius]
    );
}

module gf_base() {
    gridfinityInit(gridx, gridy, height(gridz, gridz_define, style_lip, enable_zsnap), height_internal, sl = style_lip) { }

    gridfinityBase([gridx, gridy], hole_options = hole_options, only_corners = only_corners, thumbscrew = enable_thumbscrew);
}

// Create the Gridfinity base and bin
color("tomato") {
    bin_height = height(gridz, gridz_define, style_lip, enable_zsnap);
    
    union() {
        gf_base();
        // Add the clamp holder as a child of gridfinityInit
        // Add the clamp holder as a child of gridfinityInit
        color("blue") {  
            translate([wall_thickness/2, -clamp_width/2,gridz*7])
            rotate([0, -90,0]) {            
                    rounded_rectangle(clamp_height, clamp_width, wall_thickness, 2, 0.1, 0.1, 2);
//               
            }
            //clamp_holder_attachment();
//            clamp_holder2(70, 5, 75, [2, 2, 0, 0]);
        }
        
        //gf_base();
    }
}

//clamp_holder(10, 20, 5, 1);