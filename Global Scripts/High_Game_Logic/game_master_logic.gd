class_name game_master_logic extends Node
@export var overworld_manager : overworld_manager_master_logic
@export var combat_manager : combat_manager_master_logic

func _ready() -> void:
	combat_manager.combat_won.connect(end_combat_encounter)
	%Actor_Manager.start_combat.connect(start_combat_encounter)
	
func end_combat_encounter(defeated_enemies : Array[base_enemy_actor]) -> void:
	%Actor_Manager.remove_defeated_enemies(defeated_enemies)
	%Main_Camera.make_current()
	overworld_manager.activate_overworld()

func start_combat_encounter(player_party : Array[base_player_actor], enemy_party : Array[base_enemy_actor]):
	combat_manager.initiate_combat_scene(player_party, enemy_party)
	overworld_manager.pause_overworld()
