extends RefCounted
class_name WorldCommandProcessor

const WORLD_SIZE := 32

static func apply(state: WorldState, command: WorldCommand) -> Dictionary:
	if command.actor_id.is_empty() or command.sequence <= 0 or command.command_id.is_empty():
		return {"accepted": false, "reason": "invalid_command"}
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
			var terrain_x := int(command.payload.get("x", -1))
			var terrain_z := int(command.payload.get("z", -1))
			if not _valid_cell(terrain_x, terrain_z):
				return {"accepted": false, "reason": "invalid_cell"}
			var delta := clampf(float(command.payload.get("delta", 0.0)), -3.0, 3.0)
			var key := "%d:%d" % [terrain_x, terrain_z]
			if is_zero_approx(delta):
				state.height_deltas.erase(key)
			else:
				state.height_deltas[key] = delta
		"entity_plant":
			var plant_entity_id := str(command.payload.get("entity_id", ""))
			var plant_x := int(command.payload.get("x", -1))
			var plant_z := int(command.payload.get("z", -1))
			if plant_entity_id.is_empty() or not _valid_cell(plant_x, plant_z):
				return {"accepted": false, "reason": "invalid_entity"}
			state.custom_entities[plant_entity_id] = {
				"x": plant_x,
				"z": plant_z,
				"planted_at_age": state.world_age_seconds
			}
			state.removed_entity_ids.erase(plant_entity_id)
		"entity_harvest":
			var harvest_entity_id := str(command.payload.get("entity_id", ""))
			if harvest_entity_id.is_empty() or state.removed_entity_ids.has(harvest_entity_id):
				return {"accepted": false, "reason": "entity_unavailable"}
			var is_custom_tree := state.custom_entities.has(harvest_entity_id)
			var is_generated_tree := harvest_entity_id.begins_with("wild-tree-")
			if not is_custom_tree and not is_generated_tree:
				return {"accepted": false, "reason": "entity_unavailable"}
			if is_custom_tree:
				state.custom_entities.erase(harvest_entity_id)
			else:
				state.removed_entity_ids.append(harvest_entity_id)
			state.inventory["wood"] = int(state.inventory.get("wood", 0)) + 1
		"entity_build_fence":
			var fence_id := str(command.payload.get("entity_id", ""))
			var fence_x := int(command.payload.get("x", -1))
			var fence_z := int(command.payload.get("z", -1))
			if fence_id.is_empty() or not _valid_cell(fence_x, fence_z):
				return {"accepted": false, "reason": "invalid_entity"}
			if state.custom_entities.has(fence_id):
				return {"accepted": false, "reason": "entity_exists"}
			if int(state.inventory.get("wood", 0)) < 2:
				return {"accepted": false, "reason": "not_enough_wood"}
			state.inventory["wood"] = int(state.inventory.get("wood", 0)) - 2
			state.custom_entities[fence_id] = {
				"type": "fence",
				"x": fence_x,
				"z": fence_z,
				"built_at_age": state.world_age_seconds
			}
		"entity_remove":
			var remove_entity_id := str(command.payload.get("entity_id", ""))
			if remove_entity_id.is_empty():
				return {"accepted": false, "reason": "invalid_entity"}
			if state.custom_entities.has(remove_entity_id):
				state.custom_entities.erase(remove_entity_id)
			elif not state.removed_entity_ids.has(remove_entity_id):
				state.removed_entity_ids.append(remove_entity_id)
		_:
			return {"accepted": false, "reason": "unknown_command"}

	state.revision += 1
	state.applied_command_ids.append(command.command_id)
	if state.applied_command_ids.size() > 512:
		state.applied_command_ids.pop_front()
	return {"accepted": true, "duplicate": false, "revision": state.revision}

static func _valid_cell(x: int, z: int) -> bool:
	return x >= 0 and x < WORLD_SIZE and z >= 0 and z < WORLD_SIZE
