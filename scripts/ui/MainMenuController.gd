extends Control

const InputMapManager = preload("res://scripts/input/InputMap.gd")
const LibraryService = preload("res://scripts/services/LibraryService.gd")

var favorites_container: HBoxContainer = null
var games_container: HBoxContainer = null
var programs_container: HBoxContainer = null
var details_label: RichTextLabel = null
var search_input: LineEdit = null
var user_label: Label = null
var time_label: Label = null
var internet_label: Label = null

var all_apps: Array = []
var favorites_apps: Array = []
var games_apps: Array = []
var programs_apps: Array = []
var favorites_cards: Array = []
var games_cards: Array = []
var programs_cards: Array = []
var current_selected_app: AppEntry = null
var current_selected_card: Button = null

func _ready() -> void:
	# Obtener referencias a los nodos
	favorites_container = get_node_or_null("MainVBox/ContentScroll/ContentVBox/FavoritesSection/FavoritesScroll/FavoritesHBox")
	games_container = get_node_or_null("MainVBox/ContentScroll/ContentVBox/GamesSection/GamesScroll/GamesHBox")
	programs_container = get_node_or_null("MainVBox/ContentScroll/ContentVBox/ProgramsSection/ProgramsScroll/ProgramsHBox")
	details_label = get_node_or_null("MainVBox/ContentScroll/ContentVBox/DetailsSection/DetailsPanelContainer/DetailsBox/DetailsTextLabel")
	search_input = get_node_or_null("MainVBox/HeaderBox/SearchBox/SearchInput")
	user_label = get_node_or_null("MainVBox/StatusBar/UserLabel")
	time_label = get_node_or_null("MainVBox/StatusBar/TimeLabel")
	internet_label = get_node_or_null("MainVBox/StatusBar/InternetLabel")
	
	if favorites_container == null or games_container == null or programs_container == null or details_label == null:
		push_error("No se encontraron los nodos necesarios de la escena")
		return
	
	set_process(true)
	InputMapManager.ensure_default_actions()
	all_apps = LibraryService.load_library()
	print("Apps cargadas: ", all_apps.size())
	
	_populate_lists()
	_update_status_bar()
	
	# Seleccionar el primer item de favoritos si existe
	if favorites_cards.size() > 0:
		_select_card(favorites_cards[0], favorites_apps[0])
	elif games_cards.size() > 0:
		_select_card(games_cards[0], games_apps[0])
	elif programs_cards.size() > 0:
		_select_card(programs_cards[0], programs_apps[0])

func _populate_lists() -> void:
	_clear_section(favorites_container)
	_clear_section(games_container)
	_clear_section(programs_container)

	favorites_cards.clear()
	games_cards.clear()
	programs_cards.clear()

	if search_input == null or search_input.text == "":
		favorites_apps = LibraryService.get_favorites(all_apps)
		games_apps = LibraryService.get_by_category(all_apps, "Juegos")
		programs_apps = LibraryService.get_by_category(all_apps, "Programas")

	for i in range(favorites_apps.size()):
		var card = _create_app_card(favorites_apps[i], "favorites", i)
		favorites_container.add_child(card)
		favorites_cards.append(card)

	for i in range(games_apps.size()):
		var card = _create_app_card(games_apps[i], "games", i)
		games_container.add_child(card)
		games_cards.append(card)

	for i in range(programs_apps.size()):
		var card = _create_app_card(programs_apps[i], "programs", i)
		programs_container.add_child(card)
		programs_cards.append(card)

	print("Favoritos: ", favorites_apps.size())
	print("Juegos: ", games_apps.size())
	print("Programas: ", programs_apps.size())

func _clear_section(container: HBoxContainer) -> void:
	for child in container.get_children():
		child.queue_free()

func _create_app_card(app: AppEntry, section: String, index: int) -> Button:
	var button = Button.new()
	button.toggle_mode = true
	button.toggle_mode = true
	button.custom_minimum_size = Vector2(140, 170)
	button.focus_mode = Control.FOCUS_ALL
	button.flat = true
	button.add_theme_color_override("font_color", Color(1, 1, 1))
	button.add_theme_color_override("font_color_hover", Color(1, 1, 1))
	button.add_theme_color_override("font_color_pressed", Color(1, 1, 1))
	button.add_theme_color_override("bg_color", Color(0.12, 0.12, 0.18))
	button.add_theme_color_override("bg_color_hover", Color(0.16, 0.16, 0.24))
	button.add_theme_color_override("bg_color_pressed", Color(0.18, 0.18, 0.28))
	button.add_theme_color_override("border_color", Color(0.35, 0.55, 0.85))
	button.add_theme_color_override("border_color_hover", Color(0.6, 0.8, 1))
	button.add_theme_color_override("border_color_pressed", Color(0.2, 0.5, 0.9))
	button.connect("pressed", Callable(self, "_on_app_card_pressed").bind(section, index, button))

	var card_layout = VBoxContainer.new()
	card_layout.size_flags_vertical = Control.SIZE_EXPAND_FILL
	card_layout.size_flags_horizontal = Control.SIZE_FILL
	
	var icon_box = ColorRect.new()
	icon_box.color = _get_app_color(app.name)
	icon_box.custom_minimum_size = Vector2(120, 90)
	icon_box.size_flags_horizontal = Control.SIZE_FILL
	icon_box.size_flags_vertical = Control.SIZE_FILL

	var icon_label = Label.new()
	icon_label.text = app.name.substr(0, 1).to_upper()
	icon_label.horizontal_alignment = 1
	icon_label.vertical_alignment = 1
	icon_label.size_flags_horizontal = Control.SIZE_FILL
	icon_label.size_flags_vertical = Control.SIZE_FILL
	icon_label.add_theme_font_size_override("font_size", 36)
	icon_label.add_theme_color_override("font_color", Color(1, 1, 1))
	icon_box.add_child(icon_label)

	var name_label = Label.new()
	name_label.text = app.name
	name_label.horizontal_alignment = 1
	name_label.vertical_alignment = 1
	name_label.size_flags_horizontal = Control.SIZE_FILL
	name_label.add_theme_color_override("font_color", Color(1, 1, 1))
	name_label.add_theme_font_size_override("font_size", 14)

	card_layout.add_child(icon_box)
	card_layout.add_child(name_label)
	button.add_child(card_layout)

	return button

func _get_app_color(app_name: String) -> Color:
	var colors = {
		"Visual Studio Code": Color(0.2, 0.55, 0.9),
		"Spotify": Color(0.1, 0.75, 0.35),
		"Blender": Color(0.95, 0.45, 0.2),
		"Elden Ring": Color(0.55, 0.4, 0.2),
		"Stardew Valley": Color(0.35, 0.75, 0.45),
		"The Sims 4": Color(0.35, 0.55, 0.95),
		"Hollow Knight": Color(0.15, 0.15, 0.35),
		"Terraria": Color(0.15, 0.6, 0.15),
		"GIMP": Color(0.15, 0.4, 0.75),
		"Firefox": Color(0.95, 0.35, 0.15),
		"Celeste": Color(0.8, 0.25, 0.55),
		"OBS Studio": Color(0.25, 0.25, 0.35)
	}
	return colors.get(app_name, Color(0.25, 0.25, 0.4))

func _on_app_card_pressed(section: String, index: int, button: Button) -> void:
	_clear_card_selection()
	button.set_pressed(true)
	current_selected_card = button
	if section == "favorites":
		current_selected_app = favorites_apps[index]
	elif section == "games":
		current_selected_app = games_apps[index]
	elif section == "programs":
		current_selected_app = programs_apps[index]
	_update_details(current_selected_app)

func _clear_card_selection() -> void:
	for card in favorites_cards:
		card.set_pressed(false)
	for card in games_cards:
		card.set_pressed(false)
	for card in programs_cards:
		card.set_pressed(false)

func _select_card(card: Button, app: AppEntry) -> void:
	_clear_card_selection()
	card.set_pressed(true)
	current_selected_card = card
	current_selected_app = app
	_update_details(app)

func _update_details(app: AppEntry) -> void:
	if details_label == null or app == null:
		return
	current_selected_app = app
	details_label.bbcode_enabled = true
	var usage_str = "Usos: " + str(app.usage_count)
	var fav_str = "⭐ Favorito" if app.favorite else "☆ No favorito"
	details_label.text = "[b]" + app.name + "[/b]\n\n" + app.description + "\n\n" + fav_str + "  •  " + usage_str + "\n\nRuta: " + app.exec_path

func _on_search_text_changed(new_text: String) -> void:
	if new_text == "":
		_populate_lists()
		return

	var search_results = LibraryService.search(all_apps, new_text)
	favorites_apps.clear()
	games_apps.clear()
	programs_apps.clear()
	
	for app in search_results:
		if app.favorite:
			favorites_apps.append(app)
		elif app.category == "Juegos":
			games_apps.append(app)
		elif app.category == "Programas":
			programs_apps.append(app)
	
	_populate_lists()

func _update_status_bar() -> void:
	var status = SystemInfo.get_status_info()
	if user_label != null:
		user_label.text = "👤 " + status.username
	if time_label != null:
		time_label.text = "🕐 " + status.time
	if internet_label != null:
		internet_label.text = status.internet_status

func _launch_selected() -> void:
	if current_selected_app != null:
		AppLaunchService.launch(current_selected_app)
		print("Lanzando: ", current_selected_app.name)

func _process(_delta: float) -> void:
	if time_label != null and Engine.get_frames_drawn() % 30 == 0:
		time_label.text = "🕐 " + SystemInfo.get_time_formatted()
	
	if Input.is_action_just_pressed("ui_cancel"):
		if search_input != null and search_input.text != "":
			search_input.text = ""
	elif Input.is_action_just_pressed("ui_accept"):
		_launch_selected()
