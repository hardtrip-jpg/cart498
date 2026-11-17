extends AnimatableElement

func _ready() -> void:
	offset_transform_position = Vector2(-800,0)

func animate() -> void:
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(self, "offset_transform_position", Vector2.ZERO, 0.4).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
