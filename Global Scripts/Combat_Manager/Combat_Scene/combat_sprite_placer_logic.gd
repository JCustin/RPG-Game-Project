class_name combat_sprite_placer_logic extends RefCounted

var acting_player_position : Vector2 = Vector2(376.00, 99.0)
var acting_enemy_position : Vector2 = Vector2(-56.00, -2.0)

func prepare_combat_initial_framing(acting_player : base_player_combatant, acting_enemy : base_enemy_combatant) -> void:
	prints(acting_enemy, acting_player)
	acting_player.global_position = acting_player_position
	acting_enemy.global_position = acting_enemy_position
