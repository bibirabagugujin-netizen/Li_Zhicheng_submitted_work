extends Node

enum reserch_type{
	turret_power,
	turret_health,
	player_power,
	player_health,
}


func calculate_turret_power()-> float:
	var turret_power = 1
	if reserch_status["turret_power_lv1"]["is_studyed"] == true:
		turret_power += 0.2
	if reserch_status["turret_power_lv2"]["is_studyed"] == true:
		turret_power += 0.3
	if reserch_status["turret_power_lv3"]["is_studyed"] == true:
		turret_power += 0.4
	return turret_power

func calculate_turret_health()-> float:
	var turret_health = 1
	if reserch_status["turret_health_lv1"]["is_studyed"] == true:
		turret_health += 0.4
	if reserch_status["turret_health_lv2"]["is_studyed"] == true:
		turret_health += 0.5
	if reserch_status["turret_health_lv3"]["is_studyed"] == true:
		turret_health += 0.6
	return turret_health

func calculate_player_power()-> float:
	var player_power = 1
	if reserch_status["player_power_lv1"]["is_studyed"] == true:
		player_power += 0.5
	if reserch_status["player_power_lv2"]["is_studyed"] == true:
		player_power += 0.6
	if reserch_status["player_power_lv3"]["is_studyed"] == true:
		player_power += 0.7
	return player_power

func calculate_player_health()-> float:
	var player_health = 1
	if reserch_status["player_health_lv1"]["is_studyed"] == true:
		player_health += 1
	if reserch_status["player_health_lv2"]["is_studyed"] == true:
		player_health += 1.2
	if reserch_status["player_health_lv3"]["is_studyed"] == true:
		player_health += 1.5
	return player_health

var reserch_status = {
	"turret_power_lv1":{
		"is_studying":false,
		"is_studyed":false,
	},
	"turret_power_lv2":{
		"is_studying":false,
		"is_studyed":false,
	},
	"turret_power_lv3":{
		"is_studying":false,
		"is_studyed":false,
	},
	"turret_health_lv1":{
		"is_studying":false,
		"is_studyed":false,
	},
	"turret_health_lv2":{
		"is_studying":false,
		"is_studyed":false,
	},
	"turret_health_lv3":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_power_lv1":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_power_lv2":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_power_lv3":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_health_lv1":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_health_lv2":{
		"is_studying":false,
		"is_studyed":false,
	},
	"player_health_lv3":{
		"is_studying":false,
		"is_studyed":false,
	},
}

var reserch = {
	"turret_power_lv1":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_power_lv1"]["is_studyed"] == false&&reserch_status["turret_power_lv1"]["is_studying"] == false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretPowerLV1Button.tscn"),
		"cost":[10,0,5,0,0,0],
		"discription":"消耗10金属，5火药\n提升防御塔20%攻击力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"turret_power_lv2":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_power_lv1"]["is_studyed"]== true&&reserch_status["turret_power_lv2"]["is_studyed"]== false&&reserch_status["turret_power_lv2"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretPowerLV2Button.tscn"),
		"cost":[10,5,10,5,0,0],
		"discription":"消耗10金属，5锻钢，10火药，5黄金\n提升防御塔30%攻击力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"turret_power_lv3":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_power_lv1"]["is_studyed"]== true&&reserch_status["turret_power_lv2"]["is_studyed"] == true&&reserch_status["turret_power_lv3"]["is_studyed"]== false&&reserch_status["turret_power_lv3"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretPowerLV3Button.tscn"),
		"cost":[15,15,10,10,0,0],
		"discription":"消耗15金属，15锻钢，10火药，10黄金\n提升防御塔40%攻击力,价格不菲但效果拔群\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"turret_health_lv1":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_health_lv1"]["is_studyed"]== false&&reserch_status["turret_health_lv1"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretHealthLV1Button.tscn"),
		"cost":[10,0,5,0,0,0],
		"discription":"消耗10金属，5火药\n提升防御塔40%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"turret_health_lv2":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_health_lv1"]["is_studyed"]== true&& reserch_status["turret_health_lv2"]["is_studyed"]== false&& reserch_status["turret_health_lv2"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretHealthLV2Button.tscn"),
		"cost":[10,5,10,5,0,0],
		"discription":"消耗10金属，5锻钢，10火药，5黄金\n提升防御塔50%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"turret_health_lv3":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["turret_health_lv1"]["is_studyed"]== true&&reserch_status["turret_health_lv2"]["is_studyed"]== true&& reserch_status["turret_health_lv3"]["is_studyed"]== false&& reserch_status["turret_health_lv3"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/TurretHealthLV3Button.tscn"),

		"cost":[15,15,10,10,0,0],
		"discription":"消耗15金属，15锻钢，10火药，10黄金\n提升防御塔60%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_power_lv1":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_power_lv1"]["is_studyed"]== false&&reserch_status["player_power_lv1"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerPowerLV1Button.tscn"),
		"cost":[10,0,0,0,8,0],
		"discription":"消耗10金属，8琥珀\n提升玩家50%攻击力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_power_lv2":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_power_lv1"]["is_studyed"]== true&&reserch_status["player_power_lv2"]["is_studyed"]== false&&reserch_status["player_power_lv2"]["is_studying"]==false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerPowerLV2Button.tscn"),
		"cost":[10,5,0,0,15,8],
		"discription":"消耗10金属，5锻钢，15琥珀，8红宝石\n提升玩家60%攻击力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_power_lv3":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_power_lv1"]["is_studyed"]== true&&reserch_status["player_power_lv2"]["is_studyed"]== true&&reserch_status["player_power_lv3"]["is_studyed"]== false&&reserch_status["player_power_lv3"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerPowerLV3Button.tscn"),
		"cost":[15,15,0,0,15,15],
		"discription":"消耗15金属，15锻钢，15琥珀，15红宝石\n提升玩家70%攻击力，价格不菲但效果拔群\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_health_lv1":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_health_lv1"]["is_studyed"]== false&&reserch_status["player_health_lv1"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerHealthLV1Button.tscn"),
		"cost":[10,0,0,0,8,0],
		"discription":"消耗10金属，8琥珀\n提升玩家100%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_health_lv2":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_health_lv1"]["is_studyed"]== true&& reserch_status["player_health_lv2"]["is_studyed"]== false&& reserch_status["player_health_lv2"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerHealthLV2Button.tscn"),
		"cost":[10,5,0,0,15,8],
		"discription":"消耗10金属，5锻钢，15琥珀，8红宝石\n提升玩家120%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
	"player_health_lv3":{
		"accessable":true,
		"is_studyable":func() -> bool:
			if reserch_status["player_health_lv1"]["is_studyed"]== true&&reserch_status["player_health_lv2"]["is_studyed"]== true&& reserch_status["player_health_lv3"]["is_studyed"]== false&& reserch_status["player_health_lv3"]["is_studying"]== false:
				return true
			else:
				return false,
		"is_studyed":false,
		"button":load("res://Scenes/Buttons/ReserchButton/PlayerHealthLV3Button.tscn"),
		"cost":[15,15,0,0,15,15],
		"discription":"消耗15金属，15锻钢，15琥珀，15红宝石\n提升玩家150%防御力\n需要三次工作以完成研究\n移除建筑或是更改研究选项会重置研究进度",
	},
}
