extends Label

func _ready() -> void:
	MultiplayerManager.room_id_updated.connect(func() -> void: text = MultiplayerManager.room_id)
