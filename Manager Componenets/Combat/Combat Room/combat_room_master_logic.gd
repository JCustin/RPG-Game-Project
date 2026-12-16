class_name combat_room_master_logic extends Node3D

var player_positions : Array[Node3D]
var enemy_position : Array[Node3D]

func prepare_combat_room(combat_room_data_resource : combat_room_data, player_combatants : Array[base_player_combatant], enemy_combatants : Array[base_enemy_combatant]) -> void: # custom init
	player_positions.append(%Player_Center_Position)
	player_positions.append(%Player_Left_Position)
	player_positions.append(%Player_Right_Position)
	enemy_position.append(%Enemy_Position)
	
	%Background.texture = combat_room_data_resource.combat_room_background
	
	for player : base_player_combatant in player_combatants:
		var open_spot : Node3D = _find_first_open_spot_in_player_positions()
		player.reparent(open_spot)
		player.global_position = open_spot.global_position

func _find_first_open_spot_in_player_positions() -> Node3D:
	var first_open_spot : Node3D
	
	for spot : Node3D in player_positions:
		if len(spot.get_children()) == 0:
			first_open_spot = spot
		else:
			continue
			
	return first_open_spot
	
func clear_combat_room() -> void:
	for spots : Node3D in player_positions:
		if len(spots.get_children(0)) != 0:
			spots.remove_child(spots.get_child(0))
		else:
			pass
