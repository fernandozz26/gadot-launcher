extends Node

static func ensure_default_actions() -> void:
	_ensure_action("ui_up", [_key(KEY_UP), _key(KEY_W), _joy_button(JOY_BUTTON_DPAD_UP)])
	_ensure_action("ui_down", [_key(KEY_DOWN), _key(KEY_S), _joy_button(JOY_BUTTON_DPAD_DOWN)])
	_ensure_action("ui_left", [_key(KEY_LEFT), _key(KEY_A), _joy_button(JOY_BUTTON_DPAD_LEFT)])
	_ensure_action("ui_right", [_key(KEY_RIGHT), _key(KEY_D), _joy_button(JOY_BUTTON_DPAD_RIGHT)])
	_ensure_action("ui_accept", [_key(KEY_ENTER), _key(KEY_KP_ENTER), _joy_button(JOY_BUTTON_A)])
	_ensure_action("ui_cancel", [_key(KEY_ESCAPE), _joy_button(JOY_BUTTON_B)])

static func _ensure_action(action_name: String, events: Array) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	for event in events:
		if event and not InputMap.action_has_event(action_name, event):
			InputMap.action_add_event(action_name, event)

static func _key(scancode: int) -> InputEventKey:
	var event = InputEventKey.new()
	event.keycode = scancode
	return event

static func _joy_button(button_index: int) -> InputEventJoypadButton:
	var event = InputEventJoypadButton.new()
	event.button_index = button_index
	return event
