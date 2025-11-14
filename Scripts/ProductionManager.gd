extends Node

enum big_forge_mode{
	metal,
	steel,
	both_metal_steel
}

var modes = {
	"metal":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductMetalButton.tscn"),
		"mode_name":"metal",
		"discription":"produce 8metal when work",
		"accessable":true
	},
	"steel":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductSteelButton.tscn"),
		"mode_name":"steel",
		"discription":"produce 4steel when work",
		"accessable":true
	},
	"both_metal_steel":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductBothButton.tscn"),
		"mode_name":"both_metal_steel",
		"discription":"produce 5metal and 2 steel when work",
		"accessable":true
	},
	"powder":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductPowderButton.tscn"),
		"mode_name":"powder",
		"discription":"produce 12 powder when work",
		"accessable":true
	},
	"gold":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductGoldButton.tscn"),
		"mode_name":"gold",
		"discription":"produce 7gold when work",
		"accessable":true
	},
	"both_powder_gold":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductBothButton.tscn"),
		"mode_name":"both_powder_gold",
		"discription":"produce 8powder and 5 gold when work",
		"accessable":true
	},
	"agate":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductAgateButton.tscn"),
		"mode_name":"agate",
		"discription":"produce 7 steel when work",
		"accessable":true
	},
	"ruby":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductRubyButton.tscn"),
		"mode_name":"ruby",
		"discription":"produce 5 ruby when work",
		"accessable":true
	},
	"both_agate_ruby":{
		"button":load("res://Scenes/Buttons/ProductionButton/ProductBothButton.tscn"),
		"mode_name":"both_agate_ruby",
		"discription":"produce 5agate and 3 ruby when work",
		"accessable":true
	},
}
