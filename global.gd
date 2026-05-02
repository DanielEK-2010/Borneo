extends Node

var from_minigame = false
var from_cooking = false
var written_text = {
	"Ampong": "",
	"Amin": "",
	"An": ""
}

# ===== SAVE DATA =====
var current_slot = 0  # slot yang sedang dipakai

var save_data = {
	"current_scene": "",
	"scenes_completed": [],
	"minigames_completed": [],
	"written_text": {
		"Ampong": "",
		"Amin": "",
		"An": ""
	},
	"chosen_outfit": -1,
	"fish_count": 0
}

# ===== SAVE =====
func save_game(slot: int = current_slot):
	var path = "user://save_slot_%d.json" % slot
	save_data["current_scene"] = get_tree().current_scene.scene_file_path
	save_data["written_text"] = written_text

	var file = FileAccess.open(path, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data))
		file.close()
		print("Game saved to slot ", slot)

# ===== LOAD =====
func load_game(slot: int):
	var path = "user://save_slot_%d.json" % slot
	if not FileAccess.file_exists(path):
		print("No save found in slot ", slot)
		return false

	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var json = JSON.new()
		var result = json.parse(file.get_as_text())
		file.close()
		if result == OK:
			save_data = json.get_data()
			written_text = save_data.get("written_text", written_text)
			current_slot = slot
			print("Game loaded from slot ", slot)
			return true
	return false

# ===== CEK SLOT =====
func slot_exists(slot: int) -> bool:
	return FileAccess.file_exists("user://save_slot_%d.json" % slot)

func get_slot_info(slot: int) -> Dictionary:
	if not slot_exists(slot):
		return {}
	var file = FileAccess.open("user://save_slot_%d.json" % slot, FileAccess.READ)
	if file:
		var json = JSON.new()
		var result = json.parse(file.get_as_text())
		file.close()
		if result == OK:
			return json.get_data()
	return {}

# ===== MARK SCENE COMPLETED =====
func mark_scene_completed(scene_name: String):
	if not save_data["scenes_completed"].has(scene_name):
		save_data["scenes_completed"].append(scene_name)
	save_game()

# ===== MARK MINIGAME COMPLETED =====
func mark_minigame_completed(minigame_name: String):
	if not save_data["minigames_completed"].has(minigame_name):
		save_data["minigames_completed"].append(minigame_name)
	save_game()

# ===== DELETE SLOT =====
func delete_slot(slot: int):
	var path = "user://save_slot_%d.json" % slot
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
		print("Slot ", slot, " deleted")
