@tool
extends Polygon2D

@export var radius: float = 64.0:
	set(value):
		radius = maxf(value, 1.0)
		_update_circle()

@export_range(3, 256, 1) var segments: int = 48:
	set(value):
		segments = value
		_update_circle()

func _ready() -> void:
	_update_circle()

func _update_circle() -> void:
	var points := PackedVector2Array()
	points.resize(segments)
	for i in segments:
		var angle := TAU * float(i) / float(segments)
		points[i] = Vector2(cos(angle), sin(angle)) * radius
	polygon = points
