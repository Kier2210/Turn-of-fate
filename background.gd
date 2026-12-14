extends AnimatedSprite2D

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	if not Input.is_action_just_pressed("stop_animation"):
		animated_sprite.play("bg_animation")
