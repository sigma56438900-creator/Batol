import bpy
import math
from mathutils import Vector

# Deterministic, low-poly Batol practice-court prop pack.
bpy.ops.object.select_all(action="SELECT")
bpy.ops.object.delete(use_global=False)

def material(name, color, roughness=0.72):
    mat = bpy.data.materials.new(name)
    mat.diffuse_color = (*color, 1.0)
    mat.roughness = roughness
    return mat

orange = material("Batol_Ball_Orange", (0.95, 0.25, 0.035))
dark = material("Batol_Rubber_Dark", (0.09, 0.055, 0.04))
steel = material("Batol_Hoop_Steel", (0.68, 0.76, 0.82), 0.35)
red = material("Batol_Rim_Red", (0.9, 0.08, 0.055))
white = material("Batol_Backboard_White", (0.88, 0.93, 0.96))

def uv_sphere(name, location, radius, mat):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=24, ring_count=12, radius=radius, location=location)
    obj = bpy.context.object
    obj.name = name
    obj.data.materials.append(mat)
    bpy.ops.object.shade_smooth()
    return obj

def cylinder(name, location, radius, depth, mat, rotation=(0, 0, 0)):
    bpy.ops.mesh.primitive_cylinder_add(vertices=16, radius=radius, depth=depth, location=location, rotation=rotation)
    obj = bpy.context.object
    obj.name = name
    obj.data.materials.append(mat)
    return obj

# Basketball with dark seam-like rings represented by slim torus curves.
ball = uv_sphere("Batol_Basketball", (0, 0, 1.0), 0.5, orange)
for rot in [(0, 0, 0), (math.pi / 2, 0, 0), (0, math.pi / 2, 0)]:
    bpy.ops.mesh.primitive_torus_add(major_radius=0.495, minor_radius=0.012, major_segments=48, minor_segments=8, location=(0, 0, 1.0), rotation=rot)
    bpy.context.object.name = "Basketball_Seam"
    bpy.context.object.data.materials.append(dark)

# Simple hoop and backboard prop, facing toward negative Y.
cylinder("Hoop_Post", (2.1, 0.15, 1.45), 0.055, 2.9, steel)
cylinder("Hoop_Arm", (2.1, -0.55, 2.65), 0.045, 1.2, steel, (math.pi / 2, 0, 0))
bpy.ops.mesh.primitive_cube_add(size=1, location=(2.1, -1.12, 3.05))
board = bpy.context.object
board.name = "Hoop_Backboard"
board.dimensions = (1.35, 0.09, 0.9)
board.data.materials.append(white)
bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
bpy.ops.mesh.primitive_torus_add(major_radius=0.42, minor_radius=0.035, major_segments=32, minor_segments=8, location=(2.1, -1.25, 2.72), rotation=(math.pi / 2, 0, 0))
bpy.context.object.name = "Hoop_Rim"
bpy.context.object.data.materials.append(red)

# Keep the ball and hoop as separate named objects in one GLB asset pack.
bpy.ops.object.select_all(action="SELECT")
bpy.ops.export_scene.gltf(filepath="assets/models/export_glb/batol_practice_props.glb", export_format="GLB", use_selection=True)
