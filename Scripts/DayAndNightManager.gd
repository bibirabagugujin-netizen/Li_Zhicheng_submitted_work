extends Node
@export var hold_time:float = 1.5
var day_count:int = 0

var is_global_interactive
var holding_time:float = 0
var is_pressed = false

enum phase{
	morning,
	afternoon,
	night,
}

var current_phase:phase = phase.morning
var spawners
signal phase_passed
signal night_begin
signal night_end
signal change_light
signal change_light_angle
signal day_changed

func _ready() -> void:
	spawners= get_tree().get_nodes_in_group("Spawner")

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Interacte")&&!is_global_interactive&&current_phase != phase.night:
		is_pressed = true
		holding_time = 0
	
	if Input.is_action_just_released("Interacte"):
		is_pressed = false
		holding_time = 0

func _process(delta: float) -> void:
	if is_pressed:
		holding_time+=delta
		if holding_time>=hold_time:
			next_phase()
			holding_time = 0
			is_pressed = false
	
	if current_phase == phase.night:
		for spawner in spawners:
			if spawner.is_spawing_finished != true:
				return
		var enemys = get_tree().get_nodes_in_group("Enemy")
		if enemys.size() == 0:
			end_night()


func next_phase():
	if ResorsesManager.current_work_point <0:
		TempUi.show_small_text("Workers Cant Afford Jobs\nShut down buildings or stop budilding")
		return
	if current_phase == phase.morning:
		current_phase = phase.afternoon
		ResorsesManager.apply_work_point()
		phase_passed.emit()
		change_light.emit("d9d0ba")
		change_light_angle.emit(-0.647518,-2.106613,0.364775)
	elif current_phase == phase.afternoon:
		current_phase = phase.night
		ResorsesManager.apply_work_point()
		night_begin.emit()
		change_light.emit("4c60ba")
		change_light_angle.emit(-1.387538,0.579449,3.141593)

func end_night() -> void:
		if current_phase == phase.night:
			current_phase = phase.morning
			ResorsesManager.apply_work_point()
			phase_passed.emit()
			day_count +=1
			day_changed.emit(day_count)
			for building in get_tree().get_nodes_in_group("Buildings"):
				building.recover()
			night_end.emit()
			change_light.emit("e6e1d8")
			change_light_angle.emit(-0.647518,1.691224,0.364775)
			await get_tree().process_frame  # 等待一帧，确保所有逻辑执行完毕
			SlManager.save_game()
