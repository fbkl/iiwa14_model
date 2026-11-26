// model in meters

//translate([0,0,0.9/2]) cube([1.00,1.00,0.9], center=true); 
translate([0,0,0.90-0.0235/2]) cube([1.00,1.00,0.0235], center=true); 

// pi cluster
translate([-1/2+0.23/2,-1/2+0.3/2,0.90+0.17/2]) cube([0.23,0.30,0.17], center=true); 


//parallel beams
translate([0,0,0.9+ 0.045/2]) translate([0,0.2265/2,0]) cube([1.,0.045,.045],center=true);
translate([0,0,0.9+ 0.045/2]) translate([0,-0.2265/2,0]) cube([1.,0.045,.045],center=true);

//robot arm supporting plate
translate([-0.424+0.5-0.3/2,0,0.9+0.045+0.01/2]) cube([0.3,0.3,0.01], center=true); 

//resolved translation for robot base
translate([-0.074, 0, 0.95]) %cylinder(r=0.005, h=0.1,$fn=10);

// the baseplate is offset for center of mass reasons and the robot being positioned forwards
translate([-0.424/2+0.5,0,0.9+0.045+0.01/2]) *cube([0.424,0.3,0.01], center=true); 

translate([0.274/2-0.5,0,0.9+0.045+0.01/2]) *cube([0.274,0.3,0.01], center=true); 


//cabinet
translate([0,0,0.125+0.755/2]) difference() { 
    cube([0.78,0.77,0.755], center=true);
    translate([-0.015-0.001,0,0]) cube([0.78-2*0.015,0.77-2*0.015,0.755-2*0.015], center=true);
    }
    //cabinet shelf
translate([0,0,0.125+0.755/2])   cube([0.78,0.77-0.015/2,0.015], center=true);
    
    
// metal double base
translate([0.395/2,0,0.08+0.04/2]) cube([0.395,0.71,0.04],center = true);
translate([-0.395/2,0,0.08+0.04/2]) cube([0.39,0.71,0.04],center = true);



module caster()
{
    translate([0,0,0.04]) cylinder(h=0.08,d=0.03,$fn=20);
    //sphere(0.05, $fn = 20);
    translate([0.02,0.025,0.075/2]) rotate([90,0,0]) cylinder(d=0.075, h= 0.05, $fn = 20);
}

//caster wheels
translate([0.395,0.71/2,0]) caster();
translate([-0.395,0.71/2,0]) caster();
translate([0.395,-0.71/2,0]) caster();
translate([-0.395,-0.71/2,0]) caster();
translate([0,0.71/2,0]) caster();
translate([-0,-0.71/2,0]) caster();