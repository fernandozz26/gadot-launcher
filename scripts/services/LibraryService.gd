extends Node

static func load_library() -> Array:
	var path = "res://data/library.json"
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("No se pudo abrir " + path)
		return []
	var raw_text = file.get_as_text()
	var parse = JSON.parse_string(raw_text)

	var parsed = null
	# Compatibilidad: algunas versiones/devs usan el resultado directo (Array),
	# otras usan un objeto con 'error' y 'result'. Soportamos ambos.
	if typeof(parse) == TYPE_DICTIONARY and parse.has("error") and parse.has("result"):
		if parse.error != OK:
			push_error("Error leyendo library.json: " + str(parse.error))
			return []
		parsed = parse.result
	else:
		parsed = parse

	if typeof(parsed) != TYPE_ARRAY:
		push_error("library.json no contiene un array de entradas")
		return []

	var result = []
	for item in parsed:
		var app = AppEntry.new()
		app.name = item.get("name", "")
		app.description = item.get("description", "")
		app.category = item.get("category", "")
		app.exec_path = item.get("exec_path", "")
		app.favorite = item.get("favorite", false)
		app.usage_count = item.get("usage_count", 0)
		result.append(app)
	return result

# Filtrar por categoría
static func get_by_category(all_apps: Array, category: String) -> Array:
	var filtered = []
	for app in all_apps:
		if app.category == category:
			filtered.append(app)
	return filtered

# Obtener apps favoritas
static func get_favorites(all_apps: Array) -> Array:
	var filtered = []
	for app in all_apps:
		if app.favorite:
			filtered.append(app)
	# Ordenar por usage_count (descendente)
	filtered.sort_custom(func(a, b): return a.usage_count > b.usage_count)
	return filtered

# Obtener todas las categorías únicas
static func get_all_categories(all_apps: Array) -> Array:
	var categories = []
	for app in all_apps:
		if app.category not in categories:
			categories.append(app.category)
	return categories

# Buscar por nombre o descripción
static func search(all_apps: Array, query: String) -> Array:
	var search_lower = query.to_lower()
	var results = []
	for app in all_apps:
		if search_lower in app.name.to_lower() or search_lower in app.description.to_lower():
			results.append(app)
	return results
