extends Resource
class_name GameSaveData

#动态生成物体----------------------
@export var site_datas:Array[SiteData]
@export var building_datas:Array[BuildingData]

#静态加载物体----------------------------
@export var foundation_datas:Array[FoundationData]
@export var wall_group_datas:Array[WallGroupData]
#单例-----------------------------------
#天数管理
@export var day_count:int
#资源管理
@export var resorces:Dictionary
@export var workpoint:int
#科技管理
@export var player_power:float
@export var player_health:float
@export var turret_power:float
@export var turret_health:float
@export var reserch_status:Dictionary
