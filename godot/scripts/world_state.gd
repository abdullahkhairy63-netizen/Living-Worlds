extends RefCounted
class_name WorldState

const CURRENT_SCHEMA := 1

var world_id: String
var seed: int
var schema_version: int = CURRENT_SCHEMA
var height_deltas: Dictionary = {}

func _init(p_seed: int = 0, p_world_id: String = "") -> void:
	seed = p_seed
	world_id = p_world_id if not p_world_id.is_empty() else _make_world_id(p_seed)

func to_dict() -> Dictionary:
	return {
		"schema_version": schema_version,
		"world_id": world_id,
		"seed": seed,
		"height_deltas": height_deltas.duplicate(true)
	}

static func from_dict(data: Dictionary) -> WorldState:
	var loaded := WorldState.new(int(data.get("seed", 0)), str(data.get("world_id", "")))
	loaded.schema_version = int(data.get("schema_version", 0))
	loaded.height_deltas = data.get("height_deltas", {}).duplicate(true)
	return loaded

func _make_world_id(value: int) -> String:
	return "world-%d-%08x" % [value, absi(value * 7919)]
