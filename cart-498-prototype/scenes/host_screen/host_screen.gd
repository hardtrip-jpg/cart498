extends Control

@onready var room_code_holder: AnimatableElement = %RoomCodeHolder
@onready var players_holder: HBoxContainer = %PlayersHolder
#@onready var phase_label: Label = %PhaseLabel

@onready var timer_holder: MarginContainer = %TimerHolder
@onready var host_timer: Timer = %HostTimer

@onready var tutorial: Control = %Tutorial
@onready var dance: Control = %Dance
@onready var nomination: Control = %Nomination
@onready var accusation: Control = %Accusation
@onready var voting: Control = %Voting
@onready var results: Control = %Results

@onready var player_container_accused: PlayerContainer = %PlayerContainerAccused
@onready var player_container_nominator_1: PlayerContainer = %PlayerContainerNominator1
@onready var player_container_nominator_2: PlayerContainer = %PlayerContainerNominator2
@onready var accused_by_label: Label = %AccusedByLabel

@onready var results_label: Label = %ResultsLabel

@onready var player_container: PlayerContainer = %PlayerContainer
@onready var player_container_2: PlayerContainer = %PlayerContainer2
@onready var player_container_3: PlayerContainer = %PlayerContainer3
@onready var player_container_4: PlayerContainer = %PlayerContainer4
@onready var player_container_5: PlayerContainer = %PlayerContainer5

@onready var background_light: TextureRect = %BackgroundLight

@onready var phone_icon: Control = %PhoneIcon

@onready var phase_timeline: Control = %PhaseTimeline
@onready var dance_phase_label: Label = %DancePhaseLabel
@onready var dance_texture: TextureRect = %DanceTexture
@onready var nomination_phase_label: Label = %NominationPhaseLabel
@onready var nomination_texture: TextureRect = %NominationTexture
@onready var accusation_phase_label: Label = %AccusationPhaseLabel
@onready var accusation_texture: TextureRect = %AccusationTexture
@onready var voting_phase_label: Label = %VotingPhaseLabel
@onready var voting_texture: TextureRect = %VotingTexture
@onready var results_phase_label: Label = %ResultsPhaseLabel
@onready var results_texture: TextureRect = %ResultsTexture

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		host_timer.stop()
		host_timer.timeout.emit()

func _ready() -> void:
	get_tree().create_timer(2, true).timeout.connect(end_room)
	room_code_holder.animate()
	phase_timeline.hide()
	#room_code_holder.hide()
	#tutorial.show()

func end_room() -> void:
	#print("what")
	TransitionManager.transition()
	await TransitionManager.transition_covering
	room_code_holder.hide()
	tutorial.show()
	
	for x in players_holder.get_children():
		x.modulate = Color("7a7a7ad8")
	get_tree().create_timer(0.9, true).timeout.connect(func() -> void: player_container_2.modulate = Color.WHITE)
	get_tree().create_timer(1.5, true).timeout.connect(func() -> void: player_container_5.modulate = Color.WHITE)
	get_tree().create_timer(2, true).timeout.connect(func() -> void: player_container_3.modulate = Color.WHITE)
	get_tree().create_timer(4, true).timeout.connect(func() -> void: player_container.modulate = Color.WHITE)
	get_tree().create_timer(3, true).timeout.connect(end_tutorial)
	
func end_tutorial() -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	tutorial.hide()
	players_holder.hide()
	for x in players_holder.get_children():
		x.modulate = Color.WHITE
	host_timer.wait_time = 15.0
	host_timer.timeout.connect(end_dance)
	dance.show()
	timer_holder.show()
	phone_icon.show()
	
	dance_phase_label.show()
	dance_texture.hide()
	phase_timeline.show()
	
	host_timer.start()

func end_dance() -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	dance.hide()
	
	dance_phase_label.hide()
	dance_texture.show()
	
	background_light.hide()
	host_timer.wait_time = 13.0
	host_timer.timeout.disconnect(end_dance)
	host_timer.timeout.connect(end_nomination)
	nomination.show()
	host_timer.start()
	
	nomination_phase_label.show()
	nomination_texture.hide()
	
	#phase_label.show()

func end_nomination() -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	nomination.hide()
	phone_icon.hide()
	
	nomination_phase_label.hide()
	nomination_texture.show()
	
	host_timer.wait_time = 13.0
	host_timer.timeout.disconnect(end_nomination)
	host_timer.timeout.connect(end_accusation)
	accusation.show()
	
	accusation_phase_label.show()
	accusation_texture.hide()
	
	timer_holder.hide()
	
	var tween := get_tree().create_tween().set_parallel(true)
	tween.tween_property(player_container_accused, "offset_transform_rotation", deg_to_rad(-3.7), 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.tween_property(player_container_accused, "offset_transform_position", Vector2.ZERO, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.chain().tween_property(accused_by_label, "offset_transform_position", Vector2.ZERO,0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.chain().tween_property(player_container_nominator_1, "offset_transform_rotation", 0, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.tween_property(player_container_nominator_1, "offset_transform_position", Vector2.ZERO, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.chain().tween_property(player_container_nominator_2, "offset_transform_rotation", 0, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	tween.tween_property(player_container_nominator_2, "offset_transform_position", Vector2.ZERO, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	#tween.tween_callback(timer_holder.show)
	await tween.finished
	timer_holder.show()
	host_timer.start()
	#phase_label.show()

func end_accusation() -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	phone_icon.show()
	accusation.hide()
	
	accusation_phase_label.hide()
	accusation_texture.show()
	
	host_timer.wait_time = 10.0
	host_timer.timeout.disconnect(end_accusation)
	host_timer.timeout.connect(end_voting)
	
	voting_phase_label.show()
	voting_texture.hide()
	
	voting.show()
	host_timer.start()

func end_voting() -> void:
	TransitionManager.transition()
	await TransitionManager.transition_covering
	phone_icon.hide()
	voting.hide()
	phase_timeline.hide()
	timer_holder.hide()
	results.show()
	get_tree().create_timer(5).timeout.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn"))
