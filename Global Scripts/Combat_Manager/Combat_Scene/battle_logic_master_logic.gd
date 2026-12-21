class_name battle_logic_master_logic extends Node

var combat_button_menu : Array[Node]
var player_combatants : Array[base_player_combatant]
var enemy_combatants : Array[base_enemy_combatant]
var battle_controller_master : battle_controller_logic

enum action_buttons_options {Attack_Button , Skill_Button, Item_Button, Flee_Button}
enum combat_turn {PLAYER, ENEMY}

var player_turn_logic : combat_player_logic = combat_player_logic.new()
var enemy_targeting_logic : combat_hostile_targeting_master_logic = combat_hostile_targeting_master_logic.new()


#var enemy_turn_logic : combat_enemy_logic = combat_enemy_logic.new()
func prepare_battle_logic(button_menu : Array[Node], player_combatant_party : Array[base_player_combatant], enemy_combatant_party : Array[base_enemy_combatant], battle_controller : battle_controller_logic) -> void:
	combat_button_menu = button_menu
	player_combatants = player_combatant_party
	enemy_combatants = enemy_combatant_party
	battle_controller_master = battle_controller
	
	battle_controller_master.targeting_mode_canceled.connect(_stop_targeting)

	for button : Button in button_menu:
		button.pressed.connect(_process_button.bind(button.get_meta("Button_ID")))
	
func _process_button(button_id : int):
	match button_id:
		
		action_buttons_options.Attack_Button:
			_initiate_attack()

		action_buttons_options.Skill_Button:
			_initiate_skill()
			
		action_buttons_options.Item_Button:
			_initiate_item()
			
		action_buttons_options.Flee_Button:
			_initiate_flee()

func _initiate_attack() -> void:
	_start_targeting()
	disable_menu()
func _initiate_skill() -> void:
	pass
	
func _initiate_item() -> void:
	pass
	
func _initiate_flee() -> void:
	pass
	
func _start_targeting() -> void:
	enemy_targeting_logic.identify_enemy_target_pool(enemy_combatants)
	battle_controller_master.targeting_mode = true
	
func _stop_targeting() -> void:
	enemy_targeting_logic.stop_highlighting_target()
	enable_menu()

func enable_menu() -> void:
	for button : Button in combat_button_menu:
		button.disabled = false
		
func disable_menu() -> void:
	for button : Button in combat_button_menu:
		button.disabled = true
