extends Node3D
class_name PlayerController

const MOVE_SPEED := 4.5
const WORLD_LIMIT := 15.0

var touch_direction := Vector2.ZERO

func _ready() -> void:
	var body := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.32
	capsule.height = 1.35
	body.mesh = capsule
	body.position.y = 0.72
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.18, 0.42, 0.78)
	material.roughness = 0.75
	body.material_override = material
	add_child(body)

	var marker := MeshInstance3D.new()
	var marker_mesh := SphereMesh.new()
	marker_mesh.radius = 0.12
	marker_mesh.height = 0.24
	marker.mesh = marker_mesh
	marker.position = Vector3(0.0, 1.48, -0.05)
	var marker_material := StandardMaterial3D.new()
	marker_material.albedo_color = Color(0.95, 0.78, 0.28)
	marker.material_override = marker_material
	add_child(marker)

func set_touch_direction(direction: Vector2) -> void:
	touch_direction = direction

func tick(delta: float, terrain: WorldGenerator, height_deltas: Dictionary) -> void:
	var keyboard_direction := Vector2(
		float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
		float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	)
	var direction := keyboard_direction if keyboard_direction.length_squared() > 0.0 else touch_direction
	if direction.length_squared() > 1.0:
		direction = direction.normalized()
	if direction.length_squared() > 0.0:
		position.x += direction.x * MOVE_SPEED * delta
		position.z += direction.y * MOVE_SPEED * delta
		rotation.y = atan2(direction.x, direction.y)
	position.x = clampf(position.x, -WORLD_LIMIT, WORLD_LIMIT)
	position.z = clampf(position.z, -WORLD_LIMIT, WORLD_LIMIT)
	snap_to_terrain(terrain, height_deltas)

func snap_to_terrain(terrain: WorldGenerator, height_deltas: Dictionary) -> void:
	var cell_x := clampi(roundi(position.x + 16.0), 0, 31)
	var cell_z := clampi(roundi(position.z + 16.0), 0, 31)
	position.y = terrain.get_height_at(cell_x, cell_z, height_deltas)
