extends RefCounted
class_name WorldCommandProcessor

const WORLD_SIZE := 32

static func apply(state: WorldState, command: WorldCommand) -> Dictionary:
	if command.world_id != state.world_id:
		return {"accepted": false, "reason": "wrong_world"}
	if state.applied_command_ids.has(command.command_id):
		return {"accepted": true, "duplicate": true, "revision": state.revision}
	if command.base_revision != state.revision:
		return {
			"accepted": false,
			"reason": "revision_conflict",
			"current_revision": state.revision
		}

	match command.kind:
		"terrain_height_set":
			var x := int(command.payload.get("x", -1))
			var z := int(command.payload.get("z", -1))
			if not _valid_cell(x, z):
				return {"accepted": false, "reason": "invalid_cell"}
			var delta := clampf(float(command.payload.get("delta", 0.0)), -3.0, 3.0)
			var key := "%d:%d" % [x, z]
			if is_zero_approx(delta):
				state.height_deltas.erase(key)
			else:
				state.height_deltas[key] = delta
		"entity_plant":
			var entity_id := str(command.payload.get("entity_id", ""))
			var x := int(command.payload.get("x", -1))
			var z := int(command.payload.get("z", -1))
			if entity_id.is_empty() or not _valid_cell(x, z):
				return {"accepted": false, "reason": "invalid_entity"}
			state.custom_entities[entity_id] = {"x": x, "z": z}
			state.removed_entity_ids.erase(entity_id)
		"entity_remove":
			var entity_id := str(command.payload.get("entity_id", ""))
			if entity_id.is_empty():
				return {"accepted": false, "reason": "invalid_entity"}
			if state.custom_entities.has(entity_id):
				state.custom_entities.erase(entity_id)
			elif not state.removed_entity_ids.has(entity_id):
				state.removed_entity_ids.append(entity_id)
		_:
			return {"accepted": false, "reason": "unknown_command"}

	state.revision += 1
	state.applied_command_ids.append(command.command_id)
	if state.applied_command_ids.size() > 512:
		state.applied_command_ids.pop_front()
	return {"accepted": true, "duplicate": false, "revision": state.revision}

static func _valid_cell(x: int, z: int) -> bool:
	return x >= 0 and x < WORLD_SIZE and z >= 0 and z < WORLD_SIZE
