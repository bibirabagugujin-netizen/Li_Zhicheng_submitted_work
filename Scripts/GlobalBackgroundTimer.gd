extends Node

signal timer_on
signal timer_off

var toggle := false
var timer: Timer

func _ready():
	timer = Timer.new()
	timer.wait_time = 0.5
	timer.one_shot = false
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	timer.start()

func _on_timer_timeout():
	toggle = !toggle
	if toggle:
		emit_signal("timer_on")
	else:
		emit_signal("timer_off")
