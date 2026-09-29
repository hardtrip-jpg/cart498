extends Node


signal set_state(state : String)
signal show_role

var cur_state : String = "menu"
var cur_game_view : String = "menu"

func _ready() -> void:
	set_state.connect(state_setting)
	print(OS.get_name())

func state_setting(state : String) -> void:
	cur_state = state

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		print("huh")
		if cur_game_view != "menu":
				move_state()


func move_state() -> void:
	if cur_game_view == "host":
		match cur_state:
			"lobby":
				set_state.emit("tutorial")
				return
			"tutorial":
				set_state.emit("dance")
				return
			"dance":
				set_state.emit("nomination")
				return
			"nomination":
				set_state.emit("accusation")
				return
			"accusation":
				set_state.emit("voting")
				return
			"voting":
				set_state.emit("results")
				return
			"results":
				set_state.emit("endscreen")
				return
			"endscreen":
				reset_game()
				return
	elif cur_game_view == "player":
		match cur_state:
			"room":
				set_state.emit("lobby")
				return
			"lobby":
				set_state.emit("tutorial")
				return
			"tutorial":
				set_state.emit("dance")
				return
			"dance":
				set_state.emit("nomination")
				return
			"nomination":
				set_state.emit("accusation")
				return
			"accusation":
				set_state.emit("voting")
				return
			"voting":
				set_state.emit("results")
				return
			"results":
				set_state.emit("endscreen")
				return
			"endscreen":
				reset_game()
				return
		
	
func reset_game() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")
	cur_state = "menu"
	cur_game_view = "menu"
