extends SceneTree

const WorldStateScript = preload("res://scripts/world_state.gd")
const SaveManagerScript = preload("res://scripts/world_save_manager.gd")
const GeneratorScript = preload("res://scripts/world_generator.gd")
const SimulationScript = preload("res://scripts/world_simulation.gd")
const EntitySystemScript = preload("res://scripts/world_entity_system.gd")
const CommandScript = preload("res://scripts/world_command.gd")
const CommandProcessorScript = preload("res://scripts/world_command_processor.gd")
const PlayerScript = preload("res://scripts/player_controller.gd")

var failures := 0

func _initialize() -> void:
	call_deferred("_run_tests")

func _check(condition: bool, description: String) -> void:
	if not condition:
		failures += 1
		push_error("FAILED: " + description)

func _run_tests() -> void:
	var state = WorldStateScript.new(24681357, "test-world")
	state.height_deltas["4:7"] = 0.7
	state.world_time_seconds = 82.5
	state.world_age_seconds = 720.0
	state.player_position = Vector2(2.5, -3.5)
	state.inventory = {"wood": 3}
	state.removed_entity_ids = ["wild-tree-01"]
	state.custom_entities["placed-tree-test"] = {"x": 10, "z": 12, "planted_at_age": 120.0}
	state.custom_entities["placed-fence-test"] = {"type": "fence", "x": 15, "z": 15, "built_at_age": 300.0}
	var restored = WorldStateScript.from_dict(state.to_dict())
	_check(restored.seed == state.seed, "world seed round trip")
	_check(restored.world_id == state.world_id, "world ID round trip")
	_check(restored.height_deltas["4:7"] == 0.7, "terrain mutation round trip")
	_check(is_equal_approx(restored.world_time_seconds, 82.5), "world clock round trip")
	_check(is_equal_approx(restored.world_age_seconds, 720.0), "world age round trip")
	_check(restored.player_position.is_equal_approx(Vector2(2.5, -3.5)), "player position round trip")
	_check(int(restored.inventory.get("wood", 0)) == 3, "inventory round trip")
	_check(restored.removed_entity_ids == state.removed_entity_ids, "removed entity round trip")
	_check(restored.custom_entities == state.custom_entities, "custom entity round trip")

	var save_manager = SaveManagerScript.new()
	_check(save_manager.save_world(state) == OK, "save world")
	var loaded: Dictionary = save_manager.load_world()
	_check(loaded.get("ok", false), "load saved world")
	if loaded.get("ok", false):
		_check(loaded["state"].world_id == state.world_id, "loaded world ID")
		_check(loaded["state"].height_deltas["4:7"] == 0.7, "loaded terrain mutation")
		_check(is_equal_approx(loaded["state"].world_time_seconds, 82.5), "loaded world clock")
		_check(is_equal_approx(loaded["state"].world_age_seconds, 720.0), "loaded world age")
		_check(loaded["state"].player_position.is_equal_approx(Vector2(2.5, -3.5)), "loaded player position")
		_check(int(loaded["state"].inventory.get("wood", 0)) == 3, "loaded inventory")
		_check(loaded["state"].custom_entities.has("placed-tree-test"), "loaded custom entity exists")
		if loaded["state"].custom_entities.has("placed-tree-test"):
			var saved_tree: Dictionary = loaded["state"].custom_entities["placed-tree-test"]
			_check(int(saved_tree.get("x", -1)) == 10 and int(saved_tree.get("z", -1)) == 12, "loaded custom entity coordinates")
			_check(is_equal_approx(float(saved_tree.get("planted_at_age", -1.0)), 120.0), "loaded tree planting age")

	var legacy_file := FileAccess.open("user://living_world_save.json", FileAccess.WRITE)
	_check(legacy_file != null, "open legacy save for migration test")
	if legacy_file != null:
		legacy_file.store_string(JSON.stringify({
			"schema_version": 1,
			"world_id": "legacy-world",
			"seed": 1234,
			"height_deltas": {"1:2": 0.35}
		}))
		legacy_file.close()
		var migrated: Dictionary = save_manager.load_world()
		_check(migrated.get("ok", false), "load version 1 save")
		if migrated.get("ok", false):
			_check(migrated["state"].schema_version == WorldStateScript.CURRENT_SCHEMA, "migrate save schema")
			_check(is_zero_approx(migrated["state"].world_time_seconds), "default missing world time")
			_check(is_zero_approx(migrated["state"].world_age_seconds), "default missing world age")
			_check(save_manager.save_world(migrated["state"]) == OK, "rewrite migrated save")

	var command_state = WorldStateScript.new(9876, "command-world")
	var terrain_command = CommandScript.new(
		command_state.world_id, "tester", 1, "terrain_height_set",
		{"x": 3, "z": 4, "delta": 1.25}, 0
	)
	var command_round_trip = CommandScript.from_dict(terrain_command.to_dict())
	_check(command_round_trip.command_id == terrain_command.command_id, "command serialization")
	var accepted = CommandProcessorScript.apply(command_state, terrain_command)
	_check(accepted.get("accepted", false), "accept valid world command")
	_check(command_state.revision == 1, "increment world revision")
	_check(is_equal_approx(float(command_state.height_deltas.get("3:4", 0.0)), 1.25), "apply terrain command")
	var duplicate = CommandProcessorScript.apply(command_state, terrain_command)
	_check(duplicate.get("duplicate", false), "deduplicate repeated command")
	_check(command_state.revision == 1, "duplicate does not increment revision")
	var stale_command = CommandScript.new(
		command_state.world_id, "other-client", 2, "terrain_height_set",
		{"x": 3, "z": 4, "delta": 2.0}, 0
	)
	var conflict = CommandProcessorScript.apply(command_state, stale_command)
	_check(not conflict.get("accepted", false), "reject stale revision")
	_check(conflict.get("reason", "") == "revision_conflict", "report revision conflict")
	var plant_command = CommandScript.new(
		command_state.world_id, "tester", 2, "entity_plant",
		{"entity_id": "tree-command-test", "x": 8, "z": 9}, 1
	)
	var planted = CommandProcessorScript.apply(command_state, plant_command)
	_check(planted.get("accepted", false), "accept entity plant command")
	_check(command_state.custom_entities.has("tree-command-test"), "store planted entity command")
	var harvest_command = CommandScript.new(
		command_state.world_id, "tester", 3, "entity_harvest",
		{"entity_id": "tree-command-test"}, 2
	)
	var harvested = CommandProcessorScript.apply(command_state, harvest_command)
	_check(harvested.get("accepted", false), "accept tree harvest command")
	_check(not command_state.custom_entities.has("tree-command-test"), "harvest removes planted tree")
	_check(int(command_state.inventory.get("wood", 0)) == 1, "harvest adds one wood")
	var duplicate_harvest = CommandProcessorScript.apply(command_state, harvest_command)
	_check(duplicate_harvest.get("duplicate", false), "duplicate harvest is ignored")
	_check(int(command_state.inventory.get("wood", 0)) == 1, "duplicate harvest does not duplicate wood")
	var second_harvest = CommandScript.new(
		command_state.world_id, "tester", 4, "entity_harvest",
		{"entity_id": "wild-tree-01"}, 3
	)
	var second_harvested = CommandProcessorScript.apply(command_state, second_harvest)
	_check(second_harvested.get("accepted", false), "harvest generated tree")
	_check(int(command_state.inventory.get("wood", 0)) == 2, "second harvest adds second wood")
	var build_command = CommandScript.new(
		command_state.world_id, "tester", 5, "entity_build_fence",
		{"entity_id": "fence-command-test", "x": 11, "z": 12}, 4
	)
	var built = CommandProcessorScript.apply(command_state, build_command)
	_check(built.get("accepted", false), "build fence with wood")
	_check(command_state.custom_entities.has("fence-command-test"), "store built fence")
	_check(str(command_state.custom_entities["fence-command-test"].get("type", "")) == "fence", "built entity type")
	_check(int(command_state.inventory.get("wood", 0)) == 0, "fence consumes two wood")
	var poor_build = CommandScript.new(
		command_state.world_id, "tester", 6, "entity_build_fence",
		{"entity_id": "fence-too-expensive", "x": 12, "z": 12}, 5
	)
	var rejected_build = CommandProcessorScript.apply(command_state, poor_build)
	_check(not rejected_build.get("accepted", false), "reject fence without wood")
	_check(rejected_build.get("reason", "") == "not_enough_wood", "report missing wood")
	var remove_command = CommandScript.new(
		command_state.world_id, "tester", 6, "entity_remove",
		{"entity_id": "fence-command-test"}, 5
	)
	var removed = CommandProcessorScript.apply(command_state, remove_command)
	_check(removed.get("accepted", false), "remove built fence")
	_check(not command_state.custom_entities.has("fence-command-test"), "fence removal persists")
	_check(command_state.revision == 6, "advance revision for accepted commands")
	var command_state_restored = WorldStateScript.from_dict(command_state.to_dict())
	_check(command_state_restored.revision == 6, "serialize world revision")
	_check(command_state_restored.applied_command_ids.size() == 6, "serialize applied command IDs")
	_check(int(command_state_restored.inventory.get("wood", 0)) == 0, "serialize inventory resources")
	_check(save_manager.save_world(command_state) == OK, "save command revision state")
	var command_state_loaded: Dictionary = save_manager.load_world()
	_check(command_state_loaded.get("ok", false), "load command revision state")
	if command_state_loaded.get("ok", false):
		_check(command_state_loaded["state"].revision == 6, "persist world revision")
		_check(command_state_loaded["state"].applied_command_ids.size() == 6, "persist command deduplication IDs")
		_check(int(command_state_loaded["state"].inventory.get("wood", 0)) == 0, "persist harvested and spent wood")

	var simulation = SimulationScript.new()
	simulation.world_time_seconds = 239.0
	simulation.advance(2.0)
	_check(is_equal_approx(simulation.world_time_seconds, 1.0), "day cycle wraps")
	_check(simulation.get_daylight() >= 0.08, "daylight remains clamped")
	_check(simulation.get_season_index() == 0, "spring is first season")
	simulation.world_age_seconds = SimulationScript.YEAR_LENGTH_SECONDS * 0.75
	_check(simulation.get_season_name() == "Winter", "season cycle reaches winter")

	var generator = GeneratorScript.new()
	root.add_child(generator)
	generator.generate(state.seed, state.height_deltas)
	var first_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	generator.generate(state.seed, state.height_deltas)
	var second_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	_check(first_arrays[Mesh.ARRAY_VERTEX] == second_arrays[Mesh.ARRAY_VERTEX], "same seed creates same terrain")
	generator.generate(state.seed + 1, state.height_deltas)
	var different_seed_arrays: Array = generator.get_node("GeneratedTerrain").mesh.surface_get_arrays(0)
	_check(first_arrays[Mesh.ARRAY_VERTEX] != different_seed_arrays[Mesh.ARRAY_VERTEX], "different seed changes terrain")

	var player = PlayerScript.new()
	root.add_child(player)
	player.set_touch_direction(Vector2(1, 0))
	player.tick(0.5, generator, state.height_deltas)
	_check(player.position.x > 0.0, "touch movement advances player")
	_check(is_equal_approx(player.position.y, generator.get_height_at(16 + roundi(player.position.x), 16, state.height_deltas)), "player follows terrain height")

	var entity_system = EntitySystemScript.new()
	root.add_child(entity_system)
	entity_system.rebuild(state.seed, state.removed_entity_ids, state.custom_entities, generator, state.height_deltas, state.world_age_seconds, simulation.get_season_color())
	var entity_ids_first: Array = entity_system.get_entity_ids()
	_check(entity_ids_first.size() > 0, "procedural entity placement")
	_check(entity_system.get_entity_type("placed-fence-test") == "fence", "render persistent fence entity")
	entity_system.rebuild(state.seed, state.removed_entity_ids, state.custom_entities, generator, state.height_deltas, state.world_age_seconds, simulation.get_season_color())
	_check(entity_ids_first == entity_system.get_entity_ids(), "same seed creates same entity IDs")

	entity_system.queue_free()
	player.queue_free()
	generator.queue_free()
	if failures == 0:
		print("WORLD CORE TESTS PASSED")
		quit(0)
	else:
		push_error("WORLD CORE TESTS FAILED: %d checks" % failures)
		quit(1)
