class_name combat_scene_master_logic_archive extends Node3D

var combat_camera : Camera3D # external display for Combat Manager to direct
@export var combat_room : combat_room_master_logic
@export var combat_room_info : combat_room_data


func _ready() -> void:
	combat_camera = %"Battle Camera"
	
func initiate_combat(player_party : Array[base_player_combatant], enemy_party : Array[base_enemy_combatant]) -> void:
	combat_room.prepare_combat_room(combat_room_info, player_party, enemy_party)

func clear_combat_scene() -> void:
	%"Combat Room".clear_combat_room()
	%"Combat UI".visible = false
	
