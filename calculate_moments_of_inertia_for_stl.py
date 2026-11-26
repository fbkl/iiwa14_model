import trimesh

## this is not very accurate though, because we have multiple materials, the cabinate base is probably tube steel the beams are aluminium, robot base probably solid aluminum and the wheels are a metal plastic thing
mesh = trimesh.load("Geometry/kuka_table.stl", force="mesh")
# OpenSCAD units are typically mm; scale to meters for SI units
#mesh.apply_scale(0.001) ## we are already calculating it in SI units

density = 600.0  # example: ~melamine faced particleboard 500-760 in kg/m^3
mesh.density = density

com = mesh.center_mass          # (x, y, z) in meters
inertia_com = mesh.moment_inertia  # 3x3 tensor about center of mass (kg*m^2)
print(com)
print(inertia_com)
