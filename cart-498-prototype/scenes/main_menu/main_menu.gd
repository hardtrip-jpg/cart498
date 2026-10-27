extends Control


@onready var host_button: Button = %HostButton
@onready var join_button: Button = %JoinButton

func _ready() -> void:
	#get_window().size = Vector2(1080, 1980)
	if OS.has_feature("web_android") or OS.has_feature("web_ios"):
		host_button.disabled = true
		#get_window().size = Vector2(1080, 1980)
	
	host_button.pressed.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/host_screen/host_screen.tscn"))
	join_button.pressed.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/player_screen/player_screen.tscn"))
