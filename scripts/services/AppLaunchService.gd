extends Node

class_name AppLaunchService

static func launch(app) -> void:
	if app == null:
		return
	if app.exec_path.strip_edges() == "":
		print("No hay ruta para lanzar: " + app.name)
		return
	var normalized = app.exec_path
	if normalized.begins_with("http://") or normalized.begins_with("https://"):
		OS.shell_open(normalized)
		return
	var os_name = OS.get_name().to_lower()
	if os_name == "windows":
		OS.shell_open(normalized)
	else:
		OS.shell_open(normalized)
