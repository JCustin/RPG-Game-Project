class_name overworld_manager_master_logic extends Node3D

@export var actor_manager : actor_manager_master_logic
@export var combat_manager : combat_manager_master_logic

func activate_overworld() -> void:
	actor_manager.activate_actors()
	
func pause_overworld() -> void:
	actor_manager.pause_actors()
