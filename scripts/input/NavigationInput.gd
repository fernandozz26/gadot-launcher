extends Node

static func is_up() -> bool:
    return Input.is_action_just_pressed("ui_up")

static func is_down() -> bool:
    return Input.is_action_just_pressed("ui_down")

static func is_left() -> bool:
    return Input.is_action_just_pressed("ui_left")

static func is_right() -> bool:
    return Input.is_action_just_pressed("ui_right")

static func is_accept() -> bool:
    return Input.is_action_just_pressed("ui_accept")

static func is_cancel() -> bool:
    return Input.is_action_just_pressed("ui_cancel")
