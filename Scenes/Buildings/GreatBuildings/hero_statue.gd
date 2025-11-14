extends StanderdBuilding
@export_group("saveable")
@export var power_buff :float
@export var health_buff :float
var player:Player
func _ready() -> void:
	super()
	DayAndNightManager.night_begin.connect(on_night_begin)

func get_build():
	print("123123")
	functioned()
	power_buff = 1
	health_buff = 1

func on_night_begin():
	power_buff = 1
	health_buff = 1

func remove():
	super()
	
	power_buff = 0
	health_buff = 0

func get_destoryed():
	super()
	power_buff = 0
	health_buff = 0
