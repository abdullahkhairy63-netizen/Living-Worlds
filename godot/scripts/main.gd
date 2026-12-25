extends Node3D

const WorldStateScript = preload("res://scripts/world_state.gd")
const SaveManagerScript = preload("res://scripts/world_save_manager.gd")
const GeneratorScript = preload("res://scripts/world_generator.gd")
const SimulationScript = preload("res://scripts/world_simulation.gd")
const EntitySystemScript = preload("res://scripts/world_entity_system.gd")
const CommandScript = preload("res://scripts/world_command.gd")
const CommandProcessorScript = preload("res://scripts/world_command_processor.gd")
const PlayerScript = preload("res://scripts/player_controller.gd")

var world_state
var save_manager
var world_generator
var entity_system
var player
var simulation
var sun_light: DirectionalLight3D
var world_camera: Camera3D
var camera_offset := Vector3(0, 19, 23)
var selected_cell := Vector2i(16, 16)
var status_label: Label
var last_season_index := -1
var autosave_elapsed := 0.0

func _ready() -> void:
	save_manager = SaveManagerScript.new()
	var loaded: Dictionary = save_manager.load_world()
	if loaded.get("ok", false):
		world_state = loaded["state"]
	else:
		var new_seed := int(Time.get_unix_time_from_system()) ^ randi()
		world_state = WorldStateScript.new(new_seed)
	simulation = SimulationScript.new()
	simulation.world_time_seconds = world_state.world_time_seconds
	simulation.world_age_seconds = world_state.world_age_seconds
	last_season_index = simulation.get_season_index()
	_setup_scene()
	_rebuild_world()
	player.position.x = world_state.player_position.x
	player.position.z = world_state.player_position.y
	player.snap_to_terrain(world_generator, world_state.height_deltas)
	world_camera.position = player.position + camera_offset
	_update_hud()

func _process(delta: float) -> void:
	simulation.advance(delta)
	world_state.world_time_seconds = simulation.world_time_seconds
	world_state.world_age_seconds = simulation.world_age_seconds
	player.tick(delta, world_generator, world_state.height_deltas)
	world_state.player_position = Vector2(player.position.x, player.position.z)
	world_camera.position = player.position + camera_offset
	var current_season: int = simulation.get_season_index()
	if current_season != last_season_index:
		last_season_index = current_season
		_rebuild_world()
	autosave_elapsed += delta
	if autosave_elapsed >= 30.0:
		autosave_elapsed = 0.0
		_save_world()
	var daylight: float = simulation.get_daylight()
	sun_light.light_energy = lerpf(0.08, 1.2, daylight)
	sun_light.rotation_degrees.x = lerpf(12.0, -55.0, daylight)

func _setup_scene() -> void:
	sun_light = DirectionalLight3D.new()
	sun_light.rotation_degrees = Vector3(-55, -25, 0)
	sun_light.light_energy = 1.15
	add_child(sun_light)

	world_camera = Camera3D.new()
	world_camera.position = camera_offset
	world_camera.rotation_degrees = Vector3(-38, 0, 0)
	world_camera.current = true
	add_child(world_camera)

	world_generator = GeneratorScript.new()
	world_generator.name = "WorldGenerator"
	add_child(world_generator)
	player = PlayerScript.new()
	player.name = "Player"
	add_child(player)
	entity_system = EntitySystemScript.new()
	entity_system.name = "WorldEntities"
	add_child(entity_system)

	var canvas := CanvasLayer.new()
	add_child(canvas)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	panel.custom_minimum_size = Vector2(360, 0)
	canvas.add_child(panel)
	var column := VBoxContainer.new()
	panel.add_child(column)
	var heading := Label.new()
	heading.text = "LIVING WORLDS"
	heading.add_theme_font_size_override("font_size", 22)
	column.add_child(heading)
	status_label = Label.new()
	column.add_child(status_label)
	var help := Label.new()
	help.text = "WASD / pad: move   •   Drag: pan   •   Pinch/wheel: zoom"
	column.add_child(help)
	var terrain_controls := HBoxContainer.new()
	column.add_child(terrain_controls)
	_add_button(terrain_controls, "Raise", func(): _change_selected_height(0.35))
	_add_button(terrain_controls, "Lower", func(): _change_selected_height(-0.35))
	var entity_controls := HBoxContainer.new()
	column.add_child(entity_controls)
	_add_button(entity_controls, "Plant tree", _plant_tree)
	_add_button(entity_controls, "Remove object", _remove_object)
	_add_button(entity_controls, "Harvest", _harvest_tree)
	_add_button(entity_controls, "Build fence", _build_fence)
	_add_button(entity_controls, "Save", _save_world)
	var movement_pad := VBoxContainer.new()
	column.add_child(movement_pad)
	var top_row := HBoxContainer.new()
	movement_pad.add_child(top_row)
	var top_spacer := Control.new()
	top_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_row.add_child(top_spacer)
	_add_move_button(top_row, "▲", Vector2(0, -1))
	var top_spacer_right := Control.new()
	top_spacer_right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_row.add_child(top_spacer_right)
	var middle_row := HBoxContainer.new()
	movement_pad.add_child(middle_row)
	_add_move_button(middle_row, "◀", Vector2(-1, 0))
	_add_move_button(middle_row, "▼", Vector2(0, 1))
	_add_move_button(middle_row, "▶", Vector2(1, 0))

func _add_move_button(parent: HBoxContainer, caption: String, direction: Vector2) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(56, 44)
	button.button_down.connect(func(): player.set_touch_direction(direction))
	button.button_up.connect(func(): player.set_touch_direction(Vector2.ZERO))
	parent.add_child(button)

func _add_button(parent: HBoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	parent.add_child(button)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		_pan_camera(event.relative)
		return
	if event is InputEventMagnifyGesture:
		_zoom_camera(1.0 / event.factor)
		return
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_zoom_camera(0.92)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_zoom_camera(1.08)
		return
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_LEFT: selected_cell.x = maxi(0, selected_cell.x - 1)
		KEY_RIGHT: selected_cell.x = mini(GeneratorScript.WORLD_SIZE - 1, selected_cell.x + 1)
		KEY_UP: selected_cell.y = maxi(0, selected_cell.y - 1)
		KEY_DOWN: selected_cell.y = mini(GeneratorScript.WORLD_SIZE - 1, selected_cell.y + 1)
		KEY_PLUS, KEY_KP_ADD, KEY_EQUAL: _change_selected_height(0.35)
		KEY_MINUS, KEY_KP_SUBTRACT: _change_selected_height(-0.35)
		KEY_S:
			if event.ctrl_pressed:
				_save_world()
		_:
			return
	_update_hud()

func _pan_camera(relative: Vector2) -> void:
	camera_offset.x = clampf(camera_offset.x - relative.x * 0.025, -24.0, 24.0)
	camera_offset.z = clampf(camera_offset.z + relative.y * 0.025, 8.0, 38.0)

func _zoom_camera(scale: float) -> void:
	var zoom_scale := clampf(scale, 0.88, 1.12)
	camera_offset *= zoom_scale
	camera_offset.y = clampf(camera_offset.y, 10.0, 32.0)
	camera_offset.z = clampf(camera_offset.z, 12.0, 38.0)

func _change_selected_height(amount: float) -> void:
	var key := "%d:%d" % [selected_cell.x, selected_cell.y]
	var current := float(world_state.height_deltas.get(key, 0.0))
	var updated := clampf(current + amount, -3.0, 3.0)
	_submit_world_command("terrain_height_set", {
		"x": selected_cell.x,
		"z": selected_cell.y,
		"delta": updated
	})

func _plant_tree() -> void:
	var existing_id: String = entity_system.get_entity_id_at_cell(selected_cell.x, selected_cell.y)
	if not existing_id.is_empty():
		_set_status("This tile already has a tree")
		return
	var entity_id := "placed-tree-%d-%d-%d" % [world_state.seed, selected_cell.x, selected_cell.y]
	_submit_world_command("entity_plant", {
		"entity_id": entity_id,
		"x": selected_cell.x,
		"z": selected_cell.y
	})

func _remove_object() -> void:
	var entity_id: String = entity_system.get_entity_id_at_cell(selected_cell.x, selected_cell.y)
	if entity_id.is_empty():
		_set_status("No tree near the selected tile")
		return
	_submit_world_command("entity_remove", {"entity_id": entity_id})

func _harvest_tree() -> void:
	var player_cell_x := clampi(roundi(player.position.x + 16.0), 0, 31)
	var player_cell_z := clampi(roundi(player.position.z + 16.0), 0, 31)
	var entity_id: String = entity_system.get_entity_id_at_cell(player_cell_x, player_cell_z)
	if entity_id.is_empty() or entity_system.get_entity_type(entity_id) != "tree":
		_set_status("Move closer to a tree to harvest")
		return
	_submit_world_command("entity_harvest", {"entity_id": entity_id})

func _build_fence() -> void:
	var existing_id: String = entity_system.get_entity_id_at_cell(selected_cell.x, selected_cell.y)
	if not existing_id.is_empty():
		_set_status("Selected tile is occupied")
		return
	if int(world_state.inventory.get("wood", 0)) < 2:
		_set_status("Need 2 wood to build a fence")
		return
	var fence_id := "fence-%d-%d-%d" % [world_state.seed, selected_cell.x, selected_cell.y]
	_submit_world_command("entity_build_fence", {
		"entity_id": fence_id,
		"x": selected_cell.x,
		"z": selected_cell.y
	})

func _submit_world_command(kind: String, payload: Dictionary) -> void:
	var command = CommandScript.new(
		world_state.world_id,
		"local",
		world_state.revision + 1,
		kind,
		payload,
		world_state.revision
	)
	var result: Dictionary = CommandProcessorScript.apply(world_state, command)
	if not result.get("accepted", false):
		_set_status("World change rejected: %s" % str(result.get("reason", "unknown")))
		return
	_rebuild_world()
	_save_world()
	_update_hud()

func _rebuild_world() -> void:
	world_generator.generate(world_state.seed, world_state.height_deltas)
	entity_system.rebuild(
		world_state.seed,
		world_state.removed_entity_ids,
		world_state.custom_entities,
		world_generator,
		world_state.height_deltas,
		world_state.world_age_seconds,
		simulation.get_season_color()
	)

func _save_world() -> void:
	world_state.world_time_seconds = simulation.world_time_seconds
	world_state.world_age_seconds = simulation.world_age_seconds
	world_state.player_position = Vector2(player.position.x, player.position.z)
	var result: Error = save_manager.save_world(world_state)
	if result == OK:
		_set_status("Saved successfully")
	else:
		_set_status("Save failed (error %d)" % result)
	_update_hud()

func _update_hud() -> void:
	if status_label == null:
		return
	status_label.text = "Seed: %d\nDay %d • %s • %s\nPlayer: %.1f, %.1f  •  Wood: %d\nTile: %d, %d  •  Trees: %d  •  Rev: %d" % [
		world_state.seed, simulation.get_day_number(), simulation.get_season_name(), simulation.get_clock_text(),
		player.position.x, player.position.z, int(world_state.inventory.get("wood", 0)), selected_cell.x, selected_cell.y, entity_system.get_entity_ids().size(), world_state.revision
	]

func _set_status(message: String) -> void:
	if status_label != null:
		status_label.text = message
