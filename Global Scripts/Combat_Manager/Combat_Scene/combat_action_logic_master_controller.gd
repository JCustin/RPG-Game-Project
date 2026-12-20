class_name combat_action_logic_controller extends RefCounted

func enable_action_menu(menu_buttons : Array[Button]) -> void:
	for button : Button in menu_buttons:
		button.disabled = false
	
func disable_action_menu(menu_buttons : Array[Button]) -> void:
	for button : Button in menu_buttons:
		button.disabled = true
