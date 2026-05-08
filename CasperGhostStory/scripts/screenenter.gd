extends Area2D

@export var SPEED = 400
var velocity = Vector2.ZERO
var screensize = Vector2.ZERO

func _ready() -> void:
	screensize = get_viewport_rect().size
	pass

func _process(delta: float) -> void:
	velocity = Input.get_vector("ui_left", "ui_right","ui_up", "ui_down")
	position += velocity * SPEED * delta
	
	if position.x > screensize.x:
		position.x = 0
	if position.x < 0:
		position.x = screensize.x
	if position.y > screensize.y:
		position.y = 0
	if position.y < 0:
		position.y = screensize.y
		
	if velocity.x != 0:
		$Sprite2D.flip_h = velocity.x < 0
