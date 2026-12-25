extends RefCounted
class_name WorldSaveManager

const SAVE_PATH := "user://living_world_save.json"
const TEMP_PATH := "user://living_world_save.tmp"

func save_world(state: WorldState) -> Error:
	var file := FileAccess.open(TEMP_PATH, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(state.to_dict(), "\t"))
	file.flush()
	file.close()

	var absolute_temp := ProjectSettings.globalize_path(TEMP_PATH)
	var absolute_save := ProjectSettings.globalize_path(SAVE_PATH)
	if FileAccess.file_exists(SAVE_PATH):
		var remove_error := DirAccess.remove_absolute(absolute_save)
		if remove_error != OK:
			return remove_error
	return DirAccess.rename_absolute(absolute_temp, absolute_save)

func load_world() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {"ok": false, "reason": "not_found"}
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return {"ok": false, "reason": "read_error"}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not parsed is Dictionary:
		return {"ok": false, "reason": "invalid_format"}
	var version := int(parsed.get("schema_version", 0))
	if version < 1 or version > WorldState.CURRENT_SCHEMA:
		return {"ok": false, "reason": "unsupported_version", "version": version}
	# Version 1 did not store world time; from_dict supplies a safe default.
	return {"ok": true, "state": WorldState.from_dict(parsed)}
