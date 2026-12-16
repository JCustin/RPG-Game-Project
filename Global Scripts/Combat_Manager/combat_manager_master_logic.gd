class_name combat_manager_master_logic extends Node3D

@export var overworld_manager : overworld_manager_master_logic
var combat_scene : PackedScene = preload("res://Global Scripts/Combat_Manager/Combat_Scene/combat_scene.tscn")

var enemies_fighting_in_overworld : Array[base_enemy_actor]

signal combat_won(defeated_enemies : Array[base_enemy_actor])

func initiate_combat_scene(player_party : Array[base_player_actor], enemy_party : Array[base_enemy_actor]) -> void:
	add_child(combat_scene.instantiate())
	var combat_scene_head : combat_scene_master_logic = get_child(0)
	combat_scene_head.custom_battle_initiation(player_party, enemy_party)
	var combat_camera = combat_scene_head.combat_camera
	enemies_fighting_in_overworld.append_array(enemy_party)
	combat_camera.make_current()

func close_combat_scene():
	var combat_scene_head : combat_scene_master_logic = get_child(0)
	combat_scene_head.queue_free()
	combat_won.emit(enemies_fighting_in_overworld)
	enemies_fighting_in_overworld = []
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Exit_GUI") and get_child(0) != null:
		for enemy : base_enemy_actor in enemies_fighting_in_overworld:
			enemy.queue_free()
		
		close_combat_scene()
		
