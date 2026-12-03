extends Control

var gold := 500
var food := 300
var wood := 250
var stone := 150
var troops := 20
var turn := 1
var status_label: Label
var resources_label: Label

func _ready() -> void:
    _build_ui()
    _refresh()

func _build_ui() -> void:
    var bg := ColorRect.new()
    bg.color = Color("#18212b")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)

    var margin := MarginContainer.new()
    margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    margin.add_theme_constant_override("margin_left", 24)
    margin.add_theme_constant_override("margin_right", 24)
    margin.add_theme_constant_override("margin_top", 22)
    margin.add_theme_constant_override("margin_bottom", 22)
    add_child(margin)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 14)
    margin.add_child(column)

    var title := Label.new()
    title.text = "MEDIEVAL REALMS"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 30)
    title.add_theme_color_override("font_color", Color("#e8c77b"))
    column.add_child(title)

    var subtitle := Label.new()
    subtitle.text = "RISE OF EMPIRES  •  TURN-BASED STRATEGY"
    subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitle.add_theme_font_size_override("font_size", 12)
    subtitle.add_theme_color_override("font_color", Color("#b8c3cc"))
    column.add_child(subtitle)

    resources_label = Label.new()
    resources_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    resources_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    resources_label.add_theme_font_size_override("font_size", 16)
    column.add_child(resources_label)

    var map_panel := PanelContainer.new()
    map_panel.custom_minimum_size = Vector2(0, 220)
    column.add_child(map_panel)

    var map := GridContainer.new()
    map.columns = 5
    map.add_theme_constant_override("h_separation", 5)
    map.add_theme_constant_override("v_separation", 5)
    map_panel.add_child(map)

    var tiles := ["🌲", "🌲", "🌾", "🌲", "⛰", "🌲", "🏰", "🌾", "🌲", "⛰", "🌾", "🌾", "🛖", "🌾", "🌲"]
    for tile in tiles:
        var cell := Label.new()
        cell.text = tile
        cell.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
        cell.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
        cell.custom_minimum_size = Vector2(0, 55)
        cell.add_theme_font_size_override("font_size", 25)
        cell.add_theme_color_override("font_color", Color("#f1e6ce"))
        map.add_child(cell)

    var army := Label.new()
    army.text = "Pasukan: %d" % troops
    army.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    army.name = "ArmyLabel"
    column.add_child(army)

    var actions := GridContainer.new()
    actions.columns = 2
    actions.add_theme_constant_override("h_separation", 10)
    actions.add_theme_constant_override("v_separation", 10)
    column.add_child(actions)

    _add_button(actions, "Tebang kayu (+50)", _gather_wood)
    _add_button(actions, "Panen makanan (+50)", _gather_food)
    _add_button(actions, "Rekrut 10 pasukan (-100 makanan)", _recruit)
    _add_button(actions, "Akhiri giliran", _end_turn)

    status_label = Label.new()
    status_label.text = "Bangun permukimanmu dan kembangkan pasukan."
    status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    status_label.add_theme_color_override("font_color", Color("#e8c77b"))
    column.add_child(status_label)

func _add_button(parent: GridContainer, caption: String, action: Callable) -> void:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(0, 48)
    button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button.pressed.connect(action)
    parent.add_child(button)

func _refresh() -> void:
    resources_label.text = "GOLD: %d     FOOD: %d\nWOOD: %d     STONE: %d\nGILIRAN: %d" % [gold, food, wood, stone, turn]
    var army_label := find_child("ArmyLabel", true, false) as Label
    if army_label:
        army_label.text = "Pasukan: %d" % troops

func _gather_wood() -> void:
    wood += 50
    status_label.text = "Pekerja mengumpulkan 50 kayu."
    _refresh()

func _gather_food() -> void:
    food += 50
    status_label.text = "Petani menghasilkan 50 makanan."
    _refresh()

func _recruit() -> void:
    if food < 100:
        status_label.text = "Makanan tidak cukup untuk merekrut pasukan."
        return
    food -= 100
    troops += 10
    status_label.text = "10 pasukan baru direkrut."
    _refresh()

func _end_turn() -> void:
    turn += 1
    gold += 50
    food = max(0, food - troops * 2)
    status_label.text = "Giliran berikutnya dimulai. Pasukan mengonsumsi %d makanan." % (troops * 2)
    _refresh()
