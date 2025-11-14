extends CanvasLayer


func _on_save_button_pressed() -> void:
	EmptyButton._grab_foucs()
	
	SlManager.save_game()


func _on_load_button_pressed() -> void:
	EmptyButton._grab_foucs()
	
	SlManager.load_game()
