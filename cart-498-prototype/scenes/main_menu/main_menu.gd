extends Control


@onready var host_button: Button = %HostButton
@onready var join_button: Button = %JoinButton

func _ready() -> void:
	host_button.pressed.connect(load_host)
	join_button.pressed.connect(load_player)

func load_host() -> void:
	GameManager.cur_game_view = "host"
	GameManager.set_state.emit("lobby")
	get_tree().change_scene_to_file("res://scenes/host_screen/host_screen.tscn")

func load_player() -> void:
	GameManager.cur_game_view = "player"
	GameManager.set_state.emit("room")
	get_tree().change_scene_to_file("res://scenes/mobile/player_screen.tscn")
