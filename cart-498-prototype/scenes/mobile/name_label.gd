extends HBoxContainer

@onready var button: Button = %Button

func _ready() -> void:
	button.pressed.connect(func() -> void: GameManager.show_role.emit())
	button.pressed.connect(func() -> void: print("kys"))
