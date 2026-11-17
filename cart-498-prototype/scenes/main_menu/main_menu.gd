extends Control


@onready var host_button: Button = %HostButton
@onready var join_button: Button = %JoinButton

@onready var timer: Timer = %Timer
@onready var texture_rect: TextureRect = %TextureRect

const NORDSEHER_MOUNTAINS_6531264 = preload("uid://dh8tpau6jb0sk")
const NORDSEHER_MOUNTAINS_6531264_2 = preload("uid://ckejgdva3evgc")
const NORDSEHER_MOUNTAINS_DARKT = preload("uid://6p2g84ypwuny")

func _ready() -> void:
	#get_window().size = Vector2(1080, 1980)
	if OS.has_feature("web_android") or OS.has_feature("web_ios"):
		host_button.disabled = true
		#get_window().size = Vector2(1080, 1980)
	
	host_button.pressed.connect(func() -> void: change_scene_to("res://scenes/host_screen/host_screen.tscn"))
	join_button.pressed.connect(func() -> void: change_scene_to("res://scenes/player_screen/player_screen.tscn"))
	
	timer.timeout.connect(timeout)
	timer.start()

func change_scene_to(scene : String) -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	get_tree().change_scene_to_file(scene)

func timeout() -> void:
	texture_rect.texture = NORDSEHER_MOUNTAINS_6531264
	await get_tree().create_timer(0.1).timeout
	texture_rect.texture = NORDSEHER_MOUNTAINS_DARKT
	await get_tree().create_timer(0.1).timeout
	texture_rect.texture = NORDSEHER_MOUNTAINS_6531264_2
	await get_tree().create_timer(0.1).timeout
	texture_rect.texture = NORDSEHER_MOUNTAINS_DARKT
	timer.wait_time = randf_range(3, 15)
	timer.start()
