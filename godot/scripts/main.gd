extends Node3D

const WorldStateScript = preload("res://scripts/world_state.gd")
const SaveManagerScript = preload("res://scripts/world_save_manager.gd")
const GeneratorScript = preload("res://scripts/world_generator.gd")
const SimulationScript = preload("res://scripts/world_simulation.gd")

var world_state
var save_manager
var world_generator
var simulation
var sun_light: DirectionalLight3D
var selected_cell := Vector2i(16, 16)
var status_label: Label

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
	_setup_scene()
	_rebuild_world()
	_update_hud()

func _process(delta: float) -> void:
	simulation.advance(delta)
	world_state.world_time_seconds = simulation.world_time_seconds
	var daylight: float = simulation.get_daylight()
	sun_light.light_energy = lerpf(0.08, 1.2, daylight)
	sun_light.rotation_degrees.x = lerpf(12.0, -55.0, daylight)

func _setup_scene() -> void:
	sun_light = DirectionalLight3D.new()
	sun_light.rotation_degrees = Vector3(-55, -25, 0)
	sun_light.light_energy = 1.15
	add_child(sun_light)

	var camera := Camera3D.new()
	camera.position = Vector3(0, 19, 23)
	camera.rotation_degrees = Vector3(-38, 0, 0)
	camera.current = true
	add_child(camera)

	world_generator = GeneratorScript.new()
	world_generator.name = "WorldGenerator"
	add_child(world_generator)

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
	help.text = "Arrows: select   •   +/-: edit   •   Ctrl+S: save"
	column.add_child(help)
	var controls := HBoxContainer.new()
	column.add_child(controls)
	_add_button(controls, "Raise", func(): _change_selected_height(0.35))
	_add_button(controls, "Lower", func(): _change_selected_height(-0.35))
	_add_button(controls, "Save", _save_world)

func _add_button(parent: HBoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	parent.add_child(button)

func _unhandled_input(event: InputEvent) -> void:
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

func _change_selected_height(amount: float) -> void:
	var key := "%d:%d" % [selected_cell.x, selected_cell.y]
	var current := float(world_state.height_deltas.get(key, 0.0))
	var updated := clampf(current + amount, -3.0, 3.0)
	if is_zero_approx(updated):
		world_state.height_deltas.erase(key)
	else:
		world_state.height_deltas[key] = updated
	_rebuild_world()
	_save_world()
	_update_hud()

func _rebuild_world() -> void:
	world_generator.generate(world_state.seed, world_state.height_deltas)

func _save_world() -> void:
	world_state.world_time_seconds = simulation.world_time_seconds
	var result: Error = save_manager.save_world(world_state)
	if result == OK:
		_set_status("Saved successfully")
	else:
		_set_status("Save failed (error %d)" % result)
	_update_hud()

func _update_hud() -> void:
	if status_label == null:
		return
	status_label.text = "Seed: %d\nWorld: %s\nTime: %s\nTile: %d, %d  •  Changes: %d" % [
		world_state.seed, world_state.world_id, simulation.get_clock_text(),
		selected_cell.x, selected_cell.y, world_state.height_deltas.size()
	]

func _set_status(message: String) -> void:
	if status_label != null:
		status_label.text = message
