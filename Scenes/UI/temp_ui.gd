extends Control
@onready var label: Label = $Label
@onready var small_label: Label = $SmallLabel
@onready var guide_label: Label = $GuideLabel

@onready var tutorial_label: Label = $TutorialLabel

@onready var timer: Timer = $Timer
func _ready() -> void:
	timer.timeout.connect(on_time_out)

func show_text(_s:String):
	label.text = _s
	timer.start(2)

func show_small_text(_s:String):
	small_label.text = _s
	timer.start(1)
func on_time_out():
	label.text =""
	small_label.text = ""

func _process(delta: float) -> void:
	if Input.is_action_pressed("tutorial"):
		tutorial_label.visible = true
		guide_label.visible = true
	if Input.is_action_pressed("tutorial") == false:
		tutorial_label.visible = false
		guide_label.visible = false
