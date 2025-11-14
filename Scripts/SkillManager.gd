extends Node

var current_skill:String = "strong_shoot"


var skills = {
	"grenade":{
		"button":load("res://Scenes/Buttons/SkillButton/GrenadeButton.tscn"),
		"avalable":true,
		"discription":"Consumes 1 powder
Throws a grenade at the current target, dealing very high damage",
	},
	"strong_shoot":{
		"button":load("res://Scenes/Buttons/SkillButton/StrongShootButton.tscn"),
		"avalable":true,
		"discription":"Fires a powerful arrow at the current target.",
	},
	"pray":{
		"button":load("res://Scenes/Buttons/SkillButton/PrayButton.tscn"),
		"avalable":true,
		"discription":"Consumes 2 Agate. Greatly enhances the player for a short duration.",
	},
}
