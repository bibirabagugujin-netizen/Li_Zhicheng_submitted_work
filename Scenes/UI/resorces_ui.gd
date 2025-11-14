extends Control

@onready var label: Label = $Label

func _ready() -> void:
	ResorsesManager.show_resorces.connect(show_resorces)
	show_resorces()

func show_resorces():
	label.text = "labor:"+str(ResorsesManager.work_point)+"\nCurrent Labor:"+str(ResorsesManager.current_work_point)+"\nMetal:"+str(ResorsesManager.resorces["metal"])+"\nSteel:"+str(ResorsesManager.resorces["steel"])+"\nPowder:"+str(ResorsesManager.resorces["powder"])+"\nGold:"+str(ResorsesManager.resorces["gold"])+"\nAgate:"+str(ResorsesManager.resorces["agate"])+"\nRuby:"+str(ResorsesManager.resorces["ruby"])
