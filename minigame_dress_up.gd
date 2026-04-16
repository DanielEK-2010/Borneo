extends Node2D

# =========================
# READY
# =========================
@onready var top_sprite = $Character/Top
@onready var bottom_sprite = $Character/Bottom
@onready var accessory_sprite = $Character/Accessory

@onready var top_label = $UI/VBoxContainer/TopSelector/TopLabel
@onready var bottom_label = $UI/VBoxContainer/BottomSelector/BottomLabel
@onready var acc_label = $UI/VBoxContainer/AccessorySelector/AccLabel

@onready var dialogue_label = $UI/VBoxContainer/DialogueLabel

# =========================
# DATA
# =========================

var tops = [
	preload("res://assets/top_casual.png"),
	preload("res://assets/top_formal.png"),
	preload("res://assets/top_traditional.png")
]

var bottoms = [
	preload("res://assets/bottom_jeans.png"),
	preload("res://assets/bottom_skirt.png"),
	preload("res://assets/bottom_kain.png")
]

var accessories = [
	preload("res://assets/acc_ribbon.png"),
	preload("res://assets/acc_bag.png"),
	preload("res://assets/acc_necklace.png")
]

var top_names = ["Casual", "Formal", "Traditional"]
var bottom_names = ["Jeans", "Skirt", "Kain"]
var acc_names = ["Ribbon", "Bag", "Necklace"]

# =========================
# INDEX
# =========================
var current_top = 0
var current_bottom = 0
var current_acc = 0

# =========================
# INIT
# =========================
func _ready():
	randomize()
	update_all()

# =========================
# UPDATE FUNCTIONS
# =========================

func update_all():
	update_top()
	update_bottom()
	update_acc()

func update_top():
	top_sprite.texture = tops[current_top]
	top_label.text = top_names[current_top]
	play_reaction()

func update_bottom():
	bottom_sprite.texture = bottoms[current_bottom]
	bottom_label.text = bottom_names[current_bottom]
	play_reaction()

func update_acc():
	accessory_sprite.texture = accessories[current_acc]
	acc_label.text = acc_names[current_acc]
	play_reaction()

# =========================
# ARROW CONTROL
# =========================

func next_top():
	current_top = (current_top + 1) % tops.size()
	update_top()

func prev_top():
	current_top = (current_top - 1 + tops.size()) % tops.size()
	update_top()

func next_bottom():
	current_bottom = (current_bottom + 1) % bottoms.size()
	update_bottom()

func prev_bottom():
	current_bottom = (current_bottom - 1 + bottoms.size()) % bottoms.size()
	update_bottom()

func next_acc():
	current_acc = (current_acc + 1) % accessories.size()
	update_acc()

func prev_acc():
	current_acc = (current_acc - 1 + accessories.size()) % accessories.size()
	update_acc()

# =========================
# REACTION
# =========================

func play_reaction():
	var reactions = [
		"Hmm… lucu juga",
		"Kayaknya cocok deh",
        "Hehe aku suka ini"
	]
	dialogue_label.text = reactions[randi() % reactions.size()]

# =========================
# FINISH
# =========================

func _on_finish_button_pressed():
	if current_top == 2 and current_bottom == 2 and current_acc == 0:
		dialogue_label.text = "Wah… ini aku banget! ✨"
	else:
		dialogue_label.text = "Cantik ya"


func _on_top_left_pressed() -> void:
	prev_top()


func _on_top_right_pressed() -> void:
	next_top()


func _on_bottom_left_pressed() -> void:
	prev_bottom()


func _on_bottom_right_pressed() -> void:
	next_bottom()


func _on_accessory_left_pressed() -> void:
	prev_acc()


func _on_accessory_right_pressed() -> void:
	next_acc()
