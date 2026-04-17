extends CanvasLayer

signal done(text)

@onready var ui_root = $Control
@onready var text_edit = $Control/TextEdit
@onready var button = $Control/Start  # tombol Done kamu namanya "Start"

func _ready():
	text_edit.placeholder_text = "Tuliskan harapanmu untuk tahun baru ini..."
	text_edit.grab_focus()

	ui_root.modulate.a = 0
	var tween = create_tween()
	tween.tween_property(ui_root, "modulate:a", 1.0, 0.5)
	button.pressed.connect(_on_start_pressed)

func _on_start_pressed() -> void:
	var isi = text_edit.text.strip_edges()

	if isi == "":
		print("Belum isi!")
		return

	var tween = create_tween()
	tween.tween_property(ui_root, "modulate:a", 0.0, 0.5)\
		.set_trans(Tween.TRANS_SINE)
	await tween.finished
	
	emit_signal("done", isi)
	queue_free()
