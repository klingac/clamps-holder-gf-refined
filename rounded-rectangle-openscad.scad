// Rounded Rectangle with Individual Corner Radii
// Parameters
width = 100;       // Width of rectangle
height = 50;       // Height of rectangle
thickness = 10;    // Thickness (or depth) of the rectangle
r1 = 3;           // Radius for top-right corner
r2 = 3;           // Radius for top-left corner
r3 = 3;           // Radius for bottom-left corner
r4 = 3;            // Radius for bottom-right corner

// Main module
module rounded_rectangle(width, height, thickness, r1, r2, r3, r4) {
    // Ensure radii don't exceed dimensions
    r1 = min(r1, min(width/2, height/2));
    r2 = min(r2, min(width/2, height/2));
    r3 = min(r3, min(width/2, height/2));
    r4 = min(r4, min(width/2, height/2));
    
    linear_extrude(height = thickness) {
        hull() {
            // Top-right corner
            translate([width - r1, height - r1, 0]) circle(r = r1);
            // Top-left corner
            translate([r2, height - r2, 0]) circle(r = r2);
            // Bottom-left corner
            translate([r3, r3, 0]) circle(r = r3);
            // Bottom-right corner
            translate([width - r4, r4, 0]) circle(r = r4);
        }
    }
}

// Example usage - uncomment to see with default parameters
rounded_rectangle(width, height, thickness, r1, r2, r3, r4);

// For uniform corner radius, just use the same value for all corners
// Example: rounded_rectangle(100, 50, 10, 15, 15, 15, 15);
