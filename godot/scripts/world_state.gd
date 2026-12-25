extends RefCounted
class_name WorldState

const CURRENT_SCHEMA := 7

var world_id: String
var seed: int
var schema_version: int = CURRENT_SCHEMA
var height_deltas: Dictionary = {}
var world_time_seconds: float = 0.0
var world_age_seconds: float = 0.0
var player_position: Vector2 = Vector2.ZERO
var removed_entity_ids: Array = []
var custom_entities: Dictionary = {}
var revision: int = 0
var applied_command_ids: Array = []
var inventory: Dictionary = {"wood": 0}

func _init(p_seed: int = 0, p_world_id: String = "") -> void:
	seed = p_seed
	world_id = p_world_id if not p_world_id.is_empty() else _make_world_id(p_seed)

func to_dict() -> Dictionary:
	return {
		"schema_version": CURRENT_SCHEMA,
		"world_id": world_id,
		"seed": seed,
		"height_deltas": height_deltas.duplicate(true),
		"world_time_seconds": world_time_seconds,
		"world_age_seconds": world_age_seconds,
		"player_position": [player_position.x, player_position.y],
		"removed_entity_ids": removed_entity_ids.duplicate(true),
		"custom_entities": custom_entities.duplicate(true),
		"revision": revision,
		"applied_command_ids": applied_command_ids.duplicate(true),
		"inventory": inventory.duplicate(true)
	}

static func from_dict(data: Dictionary) -> WorldState:
	var loaded := WorldState.new(int(data.get("seed", 0)), str(data.get("world_id", "")))
	loaded.schema_version = CURRENT_SCHEMA
	loaded.height_deltas = data.get("height_deltas", {}).duplicate(true)
	loaded.world_time_seconds = float(data.get("world_time_seconds", 0.0))
	loaded.world_age_seconds = float(data.get("world_age_seconds", 0.0))
	var saved_position: Variant = data.get("player_position", [0.0, 0.0])
	if saved_position is Array and saved_position.size() >= 2:
		loaded.player_position = Vector2(float(saved_position[0]), float(saved_position[1]))
	loaded.removed_entity_ids = data.get("removed_entity_ids", []).duplicate(true)
	loaded.custom_entities = data.get("custom_entities", {}).duplicate(true)
	loaded.revision = int(data.get("revision", 0))
	loaded.applied_command_ids = data.get("applied_command_ids", []).duplicate(true)
	loaded.inventory = data.get("inventory", {"wood": 0}).duplicate(true)
	return loaded

func _make_world_id(value: int) -> String:
	return "world-%d-%08x" % [value, absi(value * 7919)]
