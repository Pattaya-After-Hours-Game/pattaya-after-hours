extends Button

# District/Toybox consume pointers in _input before normal GUI dispatch.
# Main enables this handler only over those full-screen controls.
func _input(event: InputEvent) -> void:
	if not (event is InputEventScreenTouch or (event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT)):
		return
	if not get_global_rect().has_point(event.position): return
	get_viewport().set_input_as_handled()
	if event.pressed and event.device!=InputEvent.DEVICE_ID_EMULATION:
		pressed.emit()
