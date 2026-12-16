class_name actor_manager extends Node

var friendly_actors : Array[base_player_actor]

var enemy_actors : Array[base_enemy_actor]

# sends this signal out to combat_manager
signal initiate_combat(players : Array[base_player_actor], enemies : Array[base_enemy_actor])

func _ready() -> void:
	_refresh_actor_lists()
	
	for player : base_player_actor in friendly_actors:
		player.contacted_enemy.connect(prepare_combat_start)
		
func _refresh_actor_lists() -> void:
	for child : base_actor_class in get_children():
		if child.is_class("base_player_actor"):
			friendly_actors.append(child)
		
		if child.is_class("base_enemy_actor"):
			enemy_actors.append(child)
			
# sent out to combat_manager
func prepare_combat_start(surrounding_enemies : Array[base_enemy_actor]) -> void:
	var player_party : Array[base_player_actor]
	for child in friendly_actors:
		if child is base_player_actor:
			player_party.append(child)
	
	print_debug(player_party)
	initiate_combat.emit(player_party, surrounding_enemies)
