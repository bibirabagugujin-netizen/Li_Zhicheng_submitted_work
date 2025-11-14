extends Node3D

@export var random_radius:float
@export var my_spawner_number:int
@export var r: float = 3.0  # 新增参数，控制敌人生成的半径

var is_spawing_finished = false

var tonight_enemys:Dictionary
var tommoro_enemys:Dictionary
var is_tonight_has_enemy:bool
var is_tommoro_has_enemy:bool
func _ready() -> void:
	DayAndNightManager.night_begin.connect(on_night_begin)
	DayAndNightManager.night_end.connect(on_night_end)
	SlManager.loading_game.connect(on_night_end)
	on_night_end()

func on_night_begin():
	spawn_sequnce()
func on_night_end():
	tonight_enemys = LevelManager.get_enemy_counts(DayAndNightManager.day_count,my_spawner_number)
	tommoro_enemys = LevelManager.get_enemy_counts(DayAndNightManager.day_count+1,my_spawner_number)
	is_tonight_has_enemy = !tonight_enemys.is_empty()
	is_tommoro_has_enemy = !tommoro_enemys.is_empty()
	warning_indicator.visible = false

func spawn_sequnce():
	is_spawing_finished = false
	var current_day_count = DayAndNightManager.day_count
	var max_day = LevelManager.Level1_enemy_sequnce.size()
	if current_day_count > max_day:
		print("GoodJob")
		return
	var sequnce:Array = LevelManager.Level1_enemy_sequnce[current_day_count][my_spawner_number]
	var wave_size = sequnce.size()
	for i in range(sequnce.size()):
		var wave:Array = sequnce[i]
		for j in range(wave.size()-1):
			var enemy_name = wave[j][0]
			var enemy_count = wave[j][1]
			for k in range(enemy_count):
				var enemy_instance = LevelManager.enemy[enemy_name].instantiate()
				
				var angle = randf() * TAU  # 随机角度（0 到 2π）
				var offset = Vector3(cos(angle) * r, 0, sin(angle) * r)  # 计算偏移量
				enemy_instance.position = offset
				
				add_child(enemy_instance)
				await get_tree().create_timer(0.1).timeout
		if wave.size()-1 >0:
			var wait_time = wave[wave.size()-1]
			await get_tree().create_timer(wait_time).timeout
	is_spawing_finished = true

#----------------------------------------------------------------控制图标
@onready var warning_indicator: Sprite2D = $WarningIndicator


func _input(event: InputEvent) -> void:
	if Input.is_action_pressed("detail"):
		warning_indicator.visible = true
		if is_tonight_has_enemy:
			warning_indicator.material.set_shader_parameter("Color",Color(1, 0.25, 0.25))
		elif is_tommoro_has_enemy:
			warning_indicator.material.set_shader_parameter("Color",Color(1, 1, 0.25))
		else:
			warning_indicator.visible = false
	else:
		warning_indicator.visible = false
