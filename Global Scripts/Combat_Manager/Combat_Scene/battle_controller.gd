class_name battle_controller_logic extends Node

var targeting_mode : bool = false

signal targeting_mode_canceled 


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Exit_GUI") and targeting_mode == true:
		targeting_mode_canceled.emit()
