extends SceneTree

const WorldStateScript = preload("res://scripts/world_state.gd")
const SaveManagerScript = preload("res://scripts/world_save_manager.gd")
const GeneratorScript = preload("res://scripts/world_generator.gd")
const SimulationScript = preload("res://scripts/world_simulation.gd")

func _initialize() -> void:
	call_deferred("_run_tests")

func _run_tests() -> void:
	var state = WorldStateScript.new(24681357, "test-world")
	state.height_deltas["4:7"] = 0.7
	state.world_time_seconds = 82.5
	var restored = WorldStateScript.from_dict(state.to_dict())
	assert(restored.seed == state.seed)
	assert(restored.world_id == state.world_id)
	assert(restored.height_deltas["4:7"] == 0.7)
	assert(is_equal_approx(restored.world_time_seconds, 82.5))

	var save_manager = SaveManagerScript.new()
	assert(save_manager.save_world(state) == OK)
	var loaded: Dictionary = save_manager.load_world()
	assert(loaded.get("ok", false))
	assert(loaded["state"].world_id == state.world_id)
	assert(loaded["state"].height_deltas["4:7"] == 0.7)
	assert(is_equal_approx(loaded["state"].world_time_seconds, 82.5))

	# A v1 save did not contain world time; it must load with a safe default.
	var legacy_file := FileAccess.open("user://living_world_save.json", FileAccess.WRITE)
	assert(legacy_file != null)
	legacy_file.store_string(JSON.stringify({
		"schema_version": 1,
		"world_id": "legacy-world",
		"seed": 1234,
		"height_deltas": {"1:2": 0.35}
	}))
	legacy_file.close()
	var migrated: Dictionary = save_manager.load_world()
	assert(migrated.get("ok", false))
	assert(migrated["state"].schema_version == WorldStateScript.CURRENT_SCHEMA)
	assert(is_zero_approx(migrated["state"].world_time_seconds))
	assert(save_manager.save_world(migrated["state"]) == OK)

	var simulation = SimulationScript.new()
	simulation.world_time_seconds = 239.0
	simulation.advance(2.0)
	assert(is_equal_approx(simulation.world_time_seconds, 1.0))
	assert(simulation.get_daylight() >= 0.08)

	var generator = GeneratorScript.new()
	root.add_child(generator)
	await process_frame
	generator.generate(state.seed, state.height_deltas)
	var first_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	generator.generate(state.seed, state.height_deltas)
	var second_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	assert(first_arrays[Mesh.ARRAY_VERTEX] == second_arrays[Mesh.ARRAY_VERTEX])
	generator.generate(state.seed + 1, state.height_deltas)
	var different_seed_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	assert(first_arrays[Mesh.ARRAY_VERTEX] != different_seed_arrays[Mesh.ARRAY_VERTEX])

	generator.queue_free()
	print("WORLD CORE TESTS PASSED")
	quit(0)
