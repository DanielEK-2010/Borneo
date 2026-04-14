extends CanvasLayer

signal done(text)

@onready var text_edit = $TextEdit
@onready var button = $Start  # tombol Done kamu namanya "Start"

func _ready():
	text_edit.placeholder_text = "Tuliskan harapanmu untuk tahun baru ini..."
	text_edit.grab_focus()

	# OPTIONAL: animasi muncul
	self.modulate.a = 0
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)

func _on_start_pressed() -> void:
	var isi = text_edit.text.strip_edges()

	if isi == "":
		print("Belum isi!")
		return

	emit_signal("done", isi)
	queue_free()
