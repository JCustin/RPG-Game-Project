class_name actor_manager_master_logic extends Node

var party_actors : Array[base_player_actor]
var enemy_actors : Array[base_enemy_actor]

signal start_combat(player_party : Array[base_player_actor], enemy_party : Array[base_enemy_actor])

func _ready() -> void:
	_refresh_actor_lists()
	
	for p_actor : base_player_actor in party_actors:
		p_actor.contacted_enemy.connect(send_combat_signal)
		
		
	print(party_actors)

func _refresh_actor_lists() -> void:
	for child : base_actor_class in get_children():
		if child is base_player_actor:
			party_actors.append(child)
			
		if child  is base_enemy_actor:
			enemy_actors.append(child)
		
func send_combat_signal(surrounding_enemies : Array[base_enemy_actor]) -> void:
	pause_actors()
	start_combat.emit(party_actors, surrounding_enemies)

func pause_actors() -> void:
	for actor : base_actor_class in get_children():
		actor.movement_active = false
		
func activate_actors() -> void:
	for actor : base_actor_class in get_children():
		actor.movement_active = true

func remove_defeated_enemies(defeated_enemies : Array[base_enemy_actor]) -> void:
	for enemy : base_enemy_actor in defeated_enemies:
		enemy.queue_free()
