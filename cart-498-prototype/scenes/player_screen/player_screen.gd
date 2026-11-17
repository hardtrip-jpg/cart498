extends Control

@onready var background: TextureRect = %Background

@onready var room_code_screen: Control = %RoomCodeScreen

@onready var name_edit: LineEdit = %NameEdit
@onready var room_code: LineEdit = %RoomCode
@onready var join_button: Button = %JoinButton

@onready var player_name_holder: MarginContainer = %PlayerNameHolder
@onready var player_name_label: Label = %PlayerNameLabel
@onready var role_button: Button = %RoleButton

@onready var avatar_selector: Control = %AvatarSelector
@onready var tutorial: Control = %Tutorial
@onready var dance: Control = %Dance
@onready var nomination: MarginContainer = %Nomination
@onready var accusation: Control = %Accusation
@onready var end_result: RichTextLabel = %EndResult

@onready var black_avatar: Button = %BlackAvatar
@onready var white_avatar: Button = %WhiteAvatar
@onready var teal_avatar: Button = %TealAvatar
@onready var red_avatar: Button = %RedAvatar
@onready var purple_avatar: Button = %PurpleAvatar
@onready var pink_avatar: Button = %PinkAvatar
@onready var orange_avatar: Button = %OrangeAvatar
@onready var green_avatar: Button = %GreenAvatar
@onready var blue_avatar: Button = %BlueAvatar
@onready var yellow_avatar: Button = %YellowAvatar

@onready var tutorial_button: Button = %TutorialButton
@onready var tutorial_panel: VBoxContainer = %TutorialPanel
@onready var tutorial_button_timer: Timer = %TutorialButtonTimer
@onready var skip_tutorial: Button = %SkipTutorial

@onready var switch_button: Button = %SwitchButton
@onready var ability_button: Button = %AbilityButton
@onready var name_label: Label = %NameLabel
@onready var ability_reveal: HBoxContainer = %AbilityReveal
@onready var ability_name: Label = %AbilityName

@onready var nomination_confirm: Button = %NominationConfirm
@onready var nomination_deny: Button = %NominationDeny
@onready var nomination_list: VBoxContainer = %NominationList
@onready var nomination_confirmation: VBoxContainer = %NominationConfirmation

@onready var vote_kill: Button = %VoteKill
@onready var vote_save: Button = %VoteSave

@onready var role_view: Control = %RoleView
@onready var role_screen_hide: Button = %RoleScreenHide

@onready var main_viewer: VBoxContainer = %MainViewer


var cur_name : int = 0

func _ready() -> void:
	#get_window().size = Vector2(1080, 1980)
	
	background.modulate = Color("#352b42")
	
	black_avatar.pressed.connect(func() -> void: set_bg_color(Color("#212123")))
	white_avatar.pressed.connect(func() -> void: set_bg_color(Color("#868188")))
	teal_avatar.pressed.connect(func() -> void: set_bg_color(Color("#68c2d3")))
	red_avatar.pressed.connect(func() -> void: set_bg_color(Color("#b45252")))
	purple_avatar.pressed.connect(func() -> void: set_bg_color(Color("#6a536e")))
	pink_avatar.pressed.connect(func() -> void: set_bg_color(Color("#cf8acb")))
	orange_avatar.pressed.connect(func() -> void: set_bg_color(Color("#d3a068")))
	green_avatar.pressed.connect(func() -> void: set_bg_color(Color("#4e584a")))
	blue_avatar.pressed.connect(func() -> void: set_bg_color(Color("#4b80ca")))
	yellow_avatar.pressed.connect(func() -> void: set_bg_color(Color("#a77b5b")))
	
	join_button.pressed.connect(room_code_pressed)
	
	tutorial_button.button_down.connect(func() -> void: tutorial_button_timer.start())
	tutorial_button_timer.timeout.connect(tutorial_timer_timeout)
	tutorial_button.button_up.connect(func() -> void: tutorial_button_timer.stop())
	skip_tutorial.pressed.connect(end_tutorial)
	
	switch_button.pressed.connect(generate_name)
	ability_button.pressed.connect(end_dance)
	
	nomination_deny.pressed.connect(nomination_deny_pressed)
	nomination_confirm.pressed.connect(end_nomination)
	
	vote_kill.pressed.connect(end_game)
	vote_save.pressed.connect(end_game)
	
	role_button.pressed.connect(role_screen_show)
	role_screen_hide.pressed.connect(role_screen_no_show)

func room_code_pressed() -> void:
	if name_edit.text.length() <= 0:
		pass
	
	if room_code.text.length() <= 0:
		pass
	
	player_name_label.text = name_edit.text
	
	room_code_screen.hide()
	main_viewer.show()
	avatar_selector.show()

func set_bg_color(color : Color) -> void:
	background.modulate = color
	avatar_selector.hide()
	tutorial.show()

func tutorial_timer_timeout() -> void:
	tutorial_button.hide()
	tutorial_panel.show()

func end_tutorial() -> void:
	tutorial.hide()
	dance.show()
	role_button.show()

func generate_name() -> void:
	randomize()
	var pick := randi_range(1, 5)
	while pick == cur_name:
		pick = randi_range(1, 5)
	cur_name = pick
	match pick:
		1:
			name_label.text = "David"
			ability_name.text = "David"
		2:
			name_label.text = "Sophie"
			ability_name.text = "Sophie"
		3:
			name_label.text = "Zhang"
			ability_name.text = "Zhang"
		4:
			name_label.text = "Candice"
			ability_name.text = "Candice"
		5:
			name_label.text = "Tyler"
			ability_name.text = "Tyler"
		_:
			name_label.text = "Missingno"

func end_dance() -> void:
	switch_button.disabled = true
	ability_button.hide()
	ability_reveal.show()
	await get_tree().create_timer(2).timeout
	dance.hide()
	nomination.show()

func nomination_deny_pressed() -> void:
	nomination_confirmation.hide()
	nomination_list.show()

func end_nomination() -> void:
	nomination.hide()
	accusation.show()

func end_game() -> void:
	main_viewer.hide()
	end_result.show()
	get_tree().create_timer(5).timeout.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn"))

func role_screen_show() -> void:
	main_viewer.hide()
	role_view.show()

func role_screen_no_show() -> void:
	role_view.hide()
	main_viewer.show()
