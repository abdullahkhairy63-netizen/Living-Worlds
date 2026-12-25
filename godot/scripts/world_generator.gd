extends Node3D
class_name WorldGenerator

const WORLD_SIZE := 32
const CELL_SIZE := 1.0
const HEIGHT_SCALE := 2.8

var _terrain: MeshInstance3D
var _noise := FastNoiseLite.new()

func _ready() -> void:
	_terrain = MeshInstance3D.new()
	_terrain.name = "GeneratedTerrain"
	add_child(_terrain)

func generate(world_seed: int, height_deltas: Dictionary) -> void:
	_noise.seed = world_seed
	_noise.frequency = 0.055
	_noise.fractal_octaves = 3
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for z in range(WORLD_SIZE):
		for x in range(WORLD_SIZE):
			var p00 := _point(x, z, height_deltas)
			var p10 := _point(x + 1, z, height_deltas)
			var p01 := _point(x, z + 1, height_deltas)
			var p11 := _point(x + 1, z + 1, height_deltas)
			_add_triangle(surface, p00, p01, p10)
			_add_triangle(surface, p10, p01, p11)
	surface.generate_normals()
	_terrain.mesh = surface.commit()
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.24, 0.42, 0.29)
	material.roughness = 1.0
	_terrain.material_override = material

func get_height_at(x: int, z: int, deltas: Dictionary) -> float:
	return _point(x, z, deltas).y

func _point(x: int, z: int, deltas: Dictionary) -> Vector3:
	var key := "%d:%d" % [x, z]
	var base_height := _noise.get_noise_2d(float(x), float(z)) * HEIGHT_SCALE
	var delta := float(deltas.get(key, 0.0))
	return Vector3((float(x) - WORLD_SIZE * 0.5) * CELL_SIZE, base_height + delta, (float(z) - WORLD_SIZE * 0.5) * CELL_SIZE)

func _add_triangle(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	surface.add_vertex(a)
	surface.add_vertex(b)
	surface.add_vertex(c)
