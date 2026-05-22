extends Node

static func get_platform_name() -> String:
    return OS.get_name()

static func is_windows() -> bool:
    return OS.get_name().to_lower() == "windows"

static func is_linux() -> bool:
    return OS.get_name().to_lower() == "linux"

static func is_mac() -> bool:
    return OS.get_name().to_lower() == "osx" or OS.get_name().to_lower() == "macos"
