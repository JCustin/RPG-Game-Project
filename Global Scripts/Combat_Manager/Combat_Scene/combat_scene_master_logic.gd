class_name combat_scene_master_logic extends Node2D

@export var combat_camera: Camera2D

@onready var battle_logic : battle_logic_master_logic = battle_logic_master_logic.new()
@export var battle_controller: battle_controller_logic

var player_combatants : Array[base_player_combatant]
var enemy_combatants : Array[base_enemy_combatant]

func custom_battle_initiation(player_party : Array[base_player_actor], enemy_party : Array[base_enemy_actor]):
	for player : base_player_actor in player_party: 
		var p_combatant = player.stat_block.basic_combat_unit.instantiate()
		player_combatants.append(p_combatant)
		add_child(p_combatant)
		
	for enemy : base_enemy_actor in enemy_party:
		var e_combatant = enemy.stat_block.basic_combat_unit.instantiate()
		enemy_combatants.append(e_combatant)
		add_child(e_combatant)
		
	var combat_framer : combat_sprite_placer_logic = combat_sprite_placer_logic.new()
	
	combat_framer.prepare_combat_initial_framing(player_combatants[0], enemy_combatants[0])
	var action_button_container: VBoxContainer = $Action_GUI/Action_Container/Action_Button_Container
	
	battle_logic.prepare_battle_logic(action_button_container.get_children(), player_combatants, enemy_combatants, battle_controller)

	
