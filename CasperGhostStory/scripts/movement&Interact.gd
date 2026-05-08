extends CharacterBody2D

@onready var skins: Node2D = $skins
@onready var sfx : Node2D = $sfx
@onready var menu: Control = $menu

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var interacted :Object = null

func _process(delta):
	if not get_meta('canmove'): return
	velocity = Input.get_vector("ui_left", "ui_right","ui_up", "ui_down")
	position += velocity * SPEED * delta
	move_and_slide()

func _ready() -> void:
	var current_scene_file = get_tree().current_scene.scene_file_path
	
	menu.visible = not global.isPlaying
	
	if not global.haunting != "Casper": return
	
	set_collision_layer_value(2, false)
	set_collision_layer_value(1, false)
	set_collision_mask_value(2,true)
	set_collision_mask_value(1,true)

	if current_scene_file.get_file() == "murderscene.tscn":
			get_tree().change_scene_to_file.call_deferred("res://scenes/map.tscn")

func interactables(obj:Object):
	if obj:
		if obj.has_meta("doorto"):
			get_tree().change_scene_to_file('res://scenes//'+obj.get_meta("doorto")+'.tscn')
		
		elif obj.has_meta("haunt"):
			$sfx/haunt.play()
			global.haunting = obj.name
			global.captured.append(obj.name)
			global.save_game()
			obj.queue_free()
		elif obj.has_meta("role"):
			set_meta("character",obj.name)
			
			set_collision_layer_value(2, false)
			set_collision_layer_value(1, false)
			
			set_collision_mask_value(2,true)
			set_collision_mask_value(1,true)
			
			obj.free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed('interact') and interacted != null:
		interactables(interacted)
	elif event.is_action_pressed("haunt"):
		var space_state = get_world_2d().direct_space_state
		var world_position = get_global_mouse_position()
		var query = PhysicsPointQueryParameters2D.new()
		
		query.position = world_position
		query.collide_with_bodies = true

		var results = space_state.intersect_point(query)

		for result in results:
			var obj : Object = result.collider
			interactables(obj)
	elif event.is_action_pressed("menu"):
		menu.visible = not menu.visible
			
func _on_area_2d_area_entered(area: Area2D) -> void:
	var hover : Label = area.find_child('hover',true)
	
	if not hover: return
	var event_names = []
	
	for event in InputMap.action_get_events("interact"):
		var display_name = ""

		if event is InputEventKey:
			display_name = OS.get_keycode_string(event.physical_keycode)
			if display_name == "": 
				display_name = OS.get_keycode_string(event.keycode)
				
		elif event is InputEventJoypadButton:
			display_name = event.as_text().split(" (")[0]
			
		elif event is InputEventMouseButton:
			display_name = event.as_text().split(" (")[-1].replace(")", "")

		if display_name != "":
			event_names.append(display_name)
			
	var final_string = " / ".join(event_names)
	hover.text = "%s" % final_string
	
	hover.visible = true
	interacted = area
		
func _on_area_2d_area_exited(area: Area2D) -> void:
	interacted = null
	var hover : Label = area.find_child('hover',true)
	if not hover: return
	hover.visible = false

func _physics_process(_delta: float) -> void:
	var character: String = global.haunting
	
	if character.is_empty():return
	
	for skin : Node2D in skins.get_children():
		skin.visible = false	
		if skin.name == character:
			skin.visible = true
