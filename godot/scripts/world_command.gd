extends RefCounted
class_name WorldCommand

var command_id: String
var world_id: String
var actor_id: String
var sequence: int
var base_revision: int
var kind: String
var payload: Dictionary

func _init(
	p_world_id: String = "",
	p_actor_id: String = "local",
	p_sequence: int = 0,
	p_kind: String = "",
	p_payload: Dictionary = {},
	p_base_revision: int = 0,
	p_command_id: String = ""
) -> void:
	world_id = p_world_id
	actor_id = p_actor_id
	sequence = p_sequence
	kind = p_kind
	payload = p_payload.duplicate(true)
	base_revision = p_base_revision
	command_id = p_command_id if not p_command_id.is_empty() else "%s:%d:%s" % [actor_id, sequence, kind]

func to_dict() -> Dictionary:
	return {
		"command_id": command_id,
		"world_id": world_id,
		"actor_id": actor_id,
		"sequence": sequence,
		"base_revision": base_revision,
		"kind": kind,
		"payload": payload.duplicate(true)
	}

static func from_dict(data: Dictionary) -> WorldCommand:
	return WorldCommand.new(
		str(data.get("world_id", "")),
		str(data.get("actor_id", "unknown")),
		int(data.get("sequence", 0)),
		str(data.get("kind", "")),
		data.get("payload", {}),
		int(data.get("base_revision", 0)),
		str(data.get("command_id", ""))
	)
