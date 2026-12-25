extends Node3D
class_name WorldEntitySystem

const TREE_TRUNK_COLOR := Color(0.30, 0.17, 0.09)
const WILD_TREE_COUNT := 24

var _entity_cells: Dictionary = {}

func rebuild(world_seed: int, removed_ids: Array, custom_entities: Dictionary, terrain: WorldGenerator, height_deltas: Dictionary, world_age_seconds: float, season_color: Color) -> void:
	for child in get_children():
		child.queue_free()
	_entity_cells.clear()

	var rng := RandomNumberGenerator.new()
	rng.seed = world_seed
	var occupied: Dictionary = {}
	for index in range(WILD_TREE_COUNT):
		var cell := Vector2i(rng.randi_range(2, 29), rng.randi_range(2, 29))
		if occupied.has(cell):
			continue
		occupied[cell] = true
		var entity_id := "wild-tree-%02d" % index
		if removed_ids.has(entity_id):
			continue
		_spawn_tree(entity_id, cell, terrain.get_height_at(cell.x, cell.y, height_deltas), clampf(0.75 + world_age_seconds / 2400.0, 0.75, 1.2), season_color)

	for entity_id in custom_entities:
		if removed_ids.has(entity_id):
			continue
		var data: Dictionary = custom_entities[entity_id]
		var cell := Vector2i(int(data.get("x", 16)), int(data.get("z", 16)))
		var planted_at := float(data.get("planted_at_age", 0.0))
		var tree_age := maxf(world_age_seconds - planted_at, 0.0)
		var growth := clampf(0.45 + tree_age / 240.0, 0.45, 1.15)
		_spawn_tree(str(entity_id), cell, terrain.get_height_at(cell.x, cell.y, height_deltas), growth, season_color)

func get_entity_id_at_cell(x: int, z: int) -> String:
	var target := Vector2i(x, z)
	var closest_id := ""
	var closest_distance := 2.0
	for entity_id in _entity_cells:
		var cell: Vector2i = _entity_cells[entity_id]
		var distance := target.distance_squared_to(cell)
		if distance < closest_distance:
			closest_distance = distance
			closest_id = str(entity_id)
	return closest_id

func get_entity_ids() -> Array:
	var ids: Array = _entity_cells.keys()
	ids.sort()
	return ids

func _spawn_tree(entity_id: String, cell: Vector2i, terrain_height: float, growth_scale: float, leaf_color: Color) -> void:
	var root := Node3D.new()
	root.name = entity_id.replace(":", "_")
	root.position = Vector3(float(cell.x) - 16.0, terrain_height, float(cell.y) - 16.0)
	root.scale = Vector3.ONE * growth_scale
	add_child(root)
	_entity_cells[entity_id] = cell

	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.10
	trunk_mesh.bottom_radius = 0.18
	trunk_mesh.height = 1.35
	trunk.mesh = trunk_mesh
	trunk.position.y = 0.65
	var trunk_material := StandardMaterial3D.new()
	trunk_material.albedo_color = TREE_TRUNK_COLOR
	trunk_material.roughness = 1.0
	trunk.material_override = trunk_material
	root.add_child(trunk)

	var canopy := MeshInstance3D.new()
	var canopy_mesh := SphereMesh.new()
	canopy_mesh.radius = 0.72
	canopy_mesh.height = 1.45
	canopy.mesh = canopy_mesh
	canopy.position.y = 1.55
	var leaf_material := StandardMaterial3D.new()
	leaf_material.albedo_color = leaf_color
	leaf_material.roughness = 1.0
	canopy.material_override = leaf_material
	root.add_child(canopy)
