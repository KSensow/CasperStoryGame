extends BoxContainer

@onready var cutscenes: AnimationPlayer = get_parent().get_parent().find_child("cutscenes",true)
@onready var Character: CharacterBody2D = $"../../CharacterBody2D"

@onready var Casper: AnimatedSprite2D = $"../../CharacterBody2D/skins/Casper"
@onready var CasperCamera: Camera2D = $"../../CharacterBody2D/Camera2D"
@onready var CharacterAnimations: AnimationPlayer = $"../../CharacterBody2D/CharacterAnimations"
@onready var delete: Button = $delete
@onready var play: Button = $play

func _on_play_pressed() -> void:
	visible = false
	global.isPlaying = true
	
	if not cutscenes: return
	
	cutscenes.play("intro")
	
	cutscenes.animation_finished.connect(func(Finished):
		if Finished == "intro":
			CharacterAnimations.play("CameraZoom")
			Casper.play("crying")
			CharacterAnimations.animation_finished.connect(func(anim_name):
				if anim_name == "CameraZoom":
					Character.set_meta("canmove",true)
					Casper.play("idle")
					CharacterAnimations.play("RESET")
					
				)
		)

func _on_delete_pressed() -> void:
	global.delete_save_data()
	global.isPlaying = false
	get_tree().change_scene_to_file("res://scenes/murderscene.tscn")
