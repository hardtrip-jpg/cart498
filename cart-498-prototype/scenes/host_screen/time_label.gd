extends Label

@onready var host_timer: Timer = %HostTimer

func _process(delta: float) -> void:
	text = str(int(host_timer.time_left))
