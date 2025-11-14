extends Node

func _ready() -> void:
	pass
	#save_game()
# 🚀 保存当前场景
func save_game():
	var game_save_data:GameSaveData = GameSaveData.new()
	
	var foundation_datas:Array[FoundationData] = []
	get_tree().call_group("SaveableFoundation","on_save_game",foundation_datas)
	game_save_data.foundation_datas =foundation_datas
	
	var wall_group_datas:Array[WallGroupData] = []
	get_tree().call_group("SaveableWallGroup","on_save_game",wall_group_datas)
	game_save_data.wall_group_datas = wall_group_datas
	
	var site_datas:Array[SiteData] = []
	get_tree().call_group("SaveableSite","on_save_game",site_datas)
	game_save_data.site_datas = site_datas
	
	var building_datas:Array[BuildingData] = []
	get_tree().call_group("SaveableBuilding","on_save_game",building_datas)
	game_save_data.building_datas = building_datas
	
	#单例-----------------------------------------------------------------------
	game_save_data.day_count = DayAndNightManager.day_count
	game_save_data.resorces = ResorsesManager.resorces
	game_save_data.workpoint = ResorsesManager.work_point
	
	game_save_data.reserch_status = ReserchManager.reserch_status
	ResourceSaver.save(game_save_data,"user://game_save_data.tres")

signal loading_game
# 🚀 加载存档
func load_game():
	var game_save_data = ResourceLoader.load("user://game_save_data.tres") as GameSaveData
	
	for site in get_tree().get_nodes_in_group("SaveableSite"):
		site.queue_free()
	
	for site_data in game_save_data.site_datas:
		var site_scene = site_data.site_scene.instantiate()
		var parent_foundation = get_node(site_data.site_path)
		if parent_foundation:
			parent_foundation.add_child(site_scene)
	
	for building in get_tree().get_nodes_in_group("SaveableBuilding"):
		building.queue_free()
	
	for building_data in game_save_data.building_datas:
		var building_scene = building_data.building_scene.instantiate()
		var parent_foundation = get_node(building_data.building_path)
		if parent_foundation:
			parent_foundation.add_child(building_scene)
	
	
	get_tree().call_group("SaveableFoundation","on_load_game",game_save_data.foundation_datas)
	get_tree().call_group("SaveableWallGroup","on_load_game",game_save_data.wall_group_datas)
	
	#单例----------------------------------------------------------
	DayAndNightManager.day_count = game_save_data.day_count
	DayAndNightManager.day_changed.emit(DayAndNightManager.day_count)
	DayAndNightManager.change_light.emit("e6e1d8")
	DayAndNightManager.change_light_angle.emit(-1.221731,1.570796,3.141593)
	DayAndNightManager.current_phase = DayAndNightManager.phase.morning
	
	ReserchManager.reserch_status = game_save_data.reserch_status
	
	ResorsesManager.resorces = game_save_data.resorces
	ResorsesManager.work_point = game_save_data.workpoint
	await get_tree().create_timer(0.1).timeout 
	ResorsesManager.call_deferred("calculate_work_point")
	ResorsesManager.show_resorces.emit()
	
	#玩家---------------------------------------------------------
	get_tree().call_group("Player","initiate")
	
	#敌人---------------------------------------------------------
	for enemy in get_tree().get_nodes_in_group("Enemy"):
		enemy.queue_free()
	loading_game.emit()
