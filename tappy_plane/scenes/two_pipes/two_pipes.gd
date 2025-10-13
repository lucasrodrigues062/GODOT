extends Node2D

const SPEED_SCROLL: float = 120.0

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	position.x -= SPEED_SCROLL * delta


func _on_visible_on_screen_exited() -> void:
	print("TwoPipes off screen")
	set_process(false)
	queue_free()
	
