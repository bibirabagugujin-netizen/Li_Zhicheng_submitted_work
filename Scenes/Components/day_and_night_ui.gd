extends Control
@onready var label: Label = $VBoxContainer/Label

func _ready() -> void:
	DayAndNightManager.day_changed.connect(on_day_changed)

func on_day_changed(_d):
	label.text ="Day"+str(_d+1)
