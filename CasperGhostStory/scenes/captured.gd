extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global.load_game()
	
	var grandparent = get_parent().get_parent() if get_parent() else null
	
	if not grandparent: return

	var findInteract : Node2D = grandparent.find_child("interact",true)
	
	if not findInteract: return
	
	for i in global.captured:
		var find_captured = findInteract.find_child(i,true)
		if not find_captured: continue
		find_captured.queue_free()
