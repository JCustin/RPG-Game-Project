class_name target_selection_logichead extends Node

var tween : Tween

var target_list : Array
var current_target 

var target_mode_active : bool = false

signal target_selected_for_action(target)
signal target_selection_aborted()

func start_targeting_mode(target_pool) -> void:
	target_mode_active = true
	target_list = target_pool
	set_target_from_target_list(0)
	
func set_target_from_target_list(index : int) -> void:
	if current_target != null:
		stop_highlighting_target()
		
	current_target = target_list[index]
	call_deferred("highlight_target")

func stop_highlighting_target():
	tween.stop()
	tween.tween_property(current_target.sprite, "modulate", Color("ffffff"), 0.00)
	tween.custom_step(1.0)
	tween.kill()
	
func highlight_target():
	tween = create_tween()
	tween.set_loops()

	tween.tween_property(current_target.sprite, "modulate", Color("ff0000"), 0.50)
	tween.tween_property(current_target.sprite, "modulate", Color("ffffff"), 0.50)

func select_target():
	target_selected_for_action.emit(current_target)
	target_mode_active = false

func switch_targets(increment_index_value : int) -> void:
	var target_list_size : int = target_list.size()
	var new_index : int
	
	if increment_index_value < 0:
		new_index = (target_list_size - 1)
	
	elif increment_index_value > (target_list_size - 1):
		new_index = 0
		
	else:
		pass
		
	set_target_from_target_list(new_index)
	
func _input(event: InputEvent) -> void:
	if target_mode_active == true:
		
			if event.is_action_pressed("ui_down"):
				print(current_target)

			if event.is_action_pressed("Movement_Left") or event.is_action_pressed("ui_left"):
				switch_targets(-1)
				
			if event.is_action_pressed("Movement_Right") or event.is_action_pressed("ui_right"):
				switch_targets(1)
			
			if event.is_action_pressed("Exit_GUI"):
				stop_targeting_mode()
				
			if event.is_action_pressed("ui_accept"):
				select_target()

func stop_targeting_mode():
	stop_highlighting_target()
	target_mode_active = false
	
	target_selection_aborted.emit()
