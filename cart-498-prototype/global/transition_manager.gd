extends CanvasLayer

@onready var t_cells_2: TransitionRect = %TCells2

signal transition_covering
signal transition_finished

func _ready() -> void:
	t_cells_2.factor = 1
	var tween := get_tree().create_tween()
	tween.tween_property(t_cells_2, "offset_transform_rotation", deg_to_rad(180), 0.01)
	tween.tween_property(t_cells_2, "factor", 0, 0.3)
	

func transition() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property(t_cells_2, "offset_transform_rotation", deg_to_rad(0), 0.01)
	tween.tween_property(t_cells_2, "factor", 1.0, 0.3)
	tween.tween_callback(transition_covering.emit)
	tween.tween_property(t_cells_2, "offset_transform_rotation", deg_to_rad(180), 0.01)
	#t_cells_2.offset_transform_rotation = deg_to_rad(180)
	tween.tween_property(t_cells_2, "factor", 0, 0.3)
	tween.tween_callback(transition_finished.emit)
	#tween.tween_property(t_cells_2, "offset_transform_rotation", deg_to_rad(0), 0.01)
	#t_cells_2.offset_transform_rotation = deg_to_rad(0)
