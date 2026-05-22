extends Node

class_name SystemInfo

# Obtener el nombre de usuario del sistema
static func get_username() -> String:
	var username = OS.get_environment("USER")
	if username == "":
		username = OS.get_environment("USERNAME")
	if username == "":
		username = "Usuario"
	return username

# Obtener la hora actual formateada
static func get_time_formatted() -> String:
	var datetime = Time.get_datetime_dict_from_system()
	var hour = str(datetime.hour).pad_zeros(2)
	var minute = str(datetime.minute).pad_zeros(2)
	return hour + ":" + minute

# Verificar conexión a internet (ping a un servidor)
static func is_connected_to_internet() -> bool:
	# Intentar resolver un servidor DNS público (8.8.8.8)
	var result = IP.resolve_hostname("8.8.8.8", IP.TYPE_IPV4)
	
	# Si se resolvió correctamente, tenemos internet (result es una IP en string)
	return result != ""

# Obtener la fecha formateada
static func get_date_formatted() -> String:
	var datetime = Time.get_datetime_dict_from_system()
	var day = str(datetime.day).pad_zeros(2)
	var month = str(datetime.month).pad_zeros(2)
	var year = datetime.year
	return day + "/" + month + "/" + str(year)

# Obtener información del sistema completa para la barra de estado
static func get_status_info() -> Dictionary:
	return {
		"username": get_username(),
		"time": get_time_formatted(),
		"date": get_date_formatted(),
		"internet": is_connected_to_internet(),
		"internet_status": "🌐 En línea" if is_connected_to_internet() else "📡 Sin conexión"
	}
