extends Button

@onready var nomination_list: VBoxContainer = %NominationList
@onready var nomination_confirmation: VBoxContainer = %NominationConfirmation
@onready var nomination_name: Label = %NominationName

func _pressed() -> void:
	nomination_name.text = "Are you sure you want to nominate %s?" % text
	nomination_list.hide()
	nomination_confirmation.show()
