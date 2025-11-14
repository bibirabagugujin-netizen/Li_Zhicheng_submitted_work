extends Node3D
class_name AlliesTargetingComponent
enum switch_types{
	random,
	closest
}

@export var attackable_enemy_type:Datatype.enemy_types
@export var priority_enemy_variation:Datatype.enemy_variations
@export var switch_type : switch_types
@export var range :float

func serch_target():
	var target
	if switch_type == switch_types.closest:
		return serch_cloest_matching_target()
	elif switch_type == switch_types.random:
		return serch_random_matching_target()


func serch_cloest_matching_target():
	var min_distance = INF
	var closet_enemy = null
	var enemys = get_tree().get_nodes_in_group("Enemy")
	for enemy in enemys:
		if (enemy.enemy_type == attackable_enemy_type||attackable_enemy_type == Datatype.enemy_types.both) && (enemy.enemy_variation == priority_enemy_variation||priority_enemy_variation == Datatype.enemy_variations.normal):
			var distance = global_position.distance_to(enemy.global_position)
			if distance < min_distance&& distance < range:
				closet_enemy = enemy
				min_distance = distance
	
	if closet_enemy == null:
		for enemy in enemys:
			if (enemy.enemy_type == attackable_enemy_type||attackable_enemy_type == Datatype.enemy_types.both):
				var distance = global_position.distance_to(enemy.global_position)
				if distance < min_distance&& distance < range:
					closet_enemy = enemy
					min_distance = distance
	
	if closet_enemy != null:
		return closet_enemy
	else:
		return null

func serch_random_matching_target():
	var target_enemy = null
	var rng = RandomNumberGenerator.new()
	var enemys = get_tree().get_nodes_in_group("Enemy")
	var in_range_enemies =[]
	
	for enemy in enemys:
		if (enemy.enemy_type == attackable_enemy_type||attackable_enemy_type == Datatype.enemy_types.both) && (enemy.enemy_variation == priority_enemy_variation):
			var distance = global_position.distance_to(enemy.global_position)
			if distance < range:
				in_range_enemies.append(enemy)
	if in_range_enemies.size() == 0:
		for enemy in enemys:
			if (enemy.enemy_type == attackable_enemy_type||attackable_enemy_type == Datatype.enemy_types.both):
				var distance = global_position.distance_to(enemy.global_position)
				if distance < range:
					in_range_enemies.append(enemy)
	
	if in_range_enemies.size() > 0:
		target_enemy = in_range_enemies[rng.randi_range(0,in_range_enemies.size() - 1)]
		return target_enemy
	else:
		return null
