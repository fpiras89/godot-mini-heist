extends Sprite2D

@export var spin_speed: float = 2.0  # radians per second

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation += spin_speed * delta
	scale.x = sin(rotation)
	scale.y = sin(rotation)
	
