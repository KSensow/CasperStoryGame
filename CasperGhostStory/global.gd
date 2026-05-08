extends Node

var haunting : String = "Casper"
var captured: Array = []
var isPlaying = false
var save_path = "user://savegame.save"

func save_game():
	var save_file = FileAccess.open(save_path, FileAccess.WRITE)
	
	if not save_file: return

	save_file.store_var(captured)
	save_file.close()

func load_game():
	if not FileAccess.file_exists(save_path):return
	
	var save_file = FileAccess.open(save_path, FileAccess.READ)
	if not save_file:return
	
	var data = save_file.get_var()
	save_file.close()
	
	if data is Array:
		captured = data
		if captured.size() > 0:
			haunting = captured[0]
	else:
		printerr("Save data is corrupted or unexpected type: ", typeof(data))

func delete_save_data():
	if not FileAccess.file_exists(save_path): return
	
	DirAccess.remove_absolute(save_path)
	captured = []
	global.haunting = "Casper"
