extends StanderdBuilding

func get_build():
	functioned()

func functioned():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
		ResorsesManager.work_point +=3
		ResorsesManager.calculate_work_point()
		ResorsesManager.show_resorces
