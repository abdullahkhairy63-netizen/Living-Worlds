extends RefCounted
class_name WorldSimulation

const DAY_LENGTH_SECONDS := 240.0

var world_time_seconds: float = 0.0

func advance(delta: float) -> void:
	world_time_seconds = fposmod(world_time_seconds + maxf(delta, 0.0), DAY_LENGTH_SECONDS)

func get_daylight() -> float:
	var phase := world_time_seconds / DAY_LENGTH_SECONDS
	return clampf(0.5 + 0.5 * sin(phase * TAU - PI * 0.5), 0.08, 1.0)

func get_clock_text() -> String:
	var hours := int((world_time_seconds / DAY_LENGTH_SECONDS) * 24.0) % 24
	var minutes := int(fposmod(world_time_seconds, DAY_LENGTH_SECONDS) / DAY_LENGTH_SECONDS * 1440.0) % 60
	return "%02d:%02d" % [hours, minutes]
