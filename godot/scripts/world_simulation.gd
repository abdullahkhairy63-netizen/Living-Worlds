extends RefCounted
class_name WorldSimulation

const DAY_LENGTH_SECONDS := 240.0
const YEAR_LENGTH_SECONDS := DAY_LENGTH_SECONDS * 4.0
const SEASON_NAMES := ["Spring", "Summer", "Autumn", "Winter"]

var world_time_seconds: float = 0.0
var world_age_seconds: float = 0.0

func advance(delta: float) -> void:
	var safe_delta := maxf(delta, 0.0)
	world_time_seconds = fposmod(world_time_seconds + safe_delta, DAY_LENGTH_SECONDS)
	world_age_seconds += safe_delta

func get_daylight() -> float:
	var phase := world_time_seconds / DAY_LENGTH_SECONDS
	return clampf(0.5 + 0.5 * sin(phase * TAU - PI * 0.5), 0.08, 1.0)

func get_clock_text() -> String:
	var hours := int((world_time_seconds / DAY_LENGTH_SECONDS) * 24.0) % 24
	var minutes := int(fposmod(world_time_seconds, DAY_LENGTH_SECONDS) / DAY_LENGTH_SECONDS * 1440.0) % 60
	return "%02d:%02d" % [hours, minutes]

func get_season_index() -> int:
	var season_length := YEAR_LENGTH_SECONDS / 4.0
	return int(floor(fposmod(world_age_seconds, YEAR_LENGTH_SECONDS) / season_length))

func get_season_name() -> String:
	return SEASON_NAMES[get_season_index()]

func get_season_color() -> Color:
	match get_season_index():
		0: return Color(0.30, 0.58, 0.30)
		1: return Color(0.20, 0.48, 0.25)
		2: return Color(0.72, 0.39, 0.16)
		_: return Color(0.58, 0.67, 0.62)

func get_day_number() -> int:
	return int(floor(world_age_seconds / DAY_LENGTH_SECONDS)) + 1
