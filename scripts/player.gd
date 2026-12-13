extends CharacterBody2D

@export var speed: float = 200.0  # pixels per second
@export var sprint_multiplier: float = 1.6

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var current_speed: float = speed
	if Input.is_action_pressed("sprint"):
		current_speed *= sprint_multiplier
	velocity = direction * current_speed
	if direction.x > 0.0:
		$AnimatedSprite2D.play("go-right")
	if direction.x < 0.0:
		$AnimatedSprite2D.play("go-left")
	if direction.y > 0.0:
		$AnimatedSprite2D.play("go-down")
	if direction.y < 0.0:
		$AnimatedSprite2D.play("go-up")
	if velocity.is_zero_approx():
		$AnimatedSprite2D.stop()
	
	move_and_slide()
