class_name combat_hostile_targeting_master_logic extends RefCounted

var enemy_target_pool : Array[base_enemy_combatant]
var highlight_tween : Tween
var current_target : base_enemy_combatant:
	set(target):
		if current_target != null:
			current_target = null
		current_target = target
		highlight_target()
		

func identify_enemy_target_pool(target_pool : Array[base_enemy_combatant]) -> void:
	enemy_target_pool = target_pool
	current_target = target_pool[0]
	
func highlight_target() -> void:
	highlight_tween = current_target.create_tween()
	#highlight_tween.bind_node(current_target)
	highlight_tween.set_loops()
	highlight_tween.tween_property(current_target.sprite, "modulate", Color("ff0000"), 0.50)
	highlight_tween.tween_property(current_target.sprite, "modulate", Color("ffffff"), 0.50)

func stop_highlighting_target() -> void:
	highlight_tween.stop()
	highlight_tween.tween_property(current_target.sprite, "modulate", Color("ffffff"), 0.50)
	
	
