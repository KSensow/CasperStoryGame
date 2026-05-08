extends AnimationPlayer

@onready var character_body_2d: CharacterBody2D = $"../CharacterBody2D"

func _ready() -> void:
	character_body_2d.set_meta("canmove",false)
	
	if global.haunting == "Timmy":
		play("admitToPolice")
	else:
		character_body_2d.set_meta("canmove",true)
