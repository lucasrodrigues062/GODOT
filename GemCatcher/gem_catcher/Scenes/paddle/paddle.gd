extends Area2D

class_name Paddle

const SPEED: float = 400
var _vp_r: Rect2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_vp_r = get_viewport_rect()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movement: float = Input.get_axis("move_left", "move_right")
	position.x += SPEED * delta * movement

	position.x = clampf(
		position.x,
		_vp_r.position.x,
		_vp_r.end.x
	)


func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
