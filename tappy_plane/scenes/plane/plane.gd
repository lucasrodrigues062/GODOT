extends CharacterBody2D

const JUMP_POWER: float = -350.0
@onready var animation_player: AnimationPlayer = $animation_player
@onready var animated_sprite_2d: AnimatedSprite2D = $animated_sprite_2d
var _gravity = ProjectSettings.get("physics/2d/default_gravity")

func _ready() -> void:
	print("Plane ready")
	print("Gravity: ", _gravity)

func jump(delta: float) -> void:
	if not is_on_floor():
		velocity.y += _gravity * delta
	else:
		velocity.y = 0
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_POWER
		animation_player.play("jump")

func _physics_process(delta: float) -> void:
	jump(delta)
	move_and_slide()

	if is_on_floor():
		die()


func die() -> void:
	animated_sprite_2d.stop()
	set_physics_process(false)
	