extends SubViewport

@onready var progress_bar: ProgressBar = $ProgressBar



func _process(delta: float) -> void:
	if DayAndNightManager.holding_time > 0:
		progress_bar.visible = true
		progress_bar.value = DayAndNightManager.holding_time
	else:
		progress_bar.visible = false
	
