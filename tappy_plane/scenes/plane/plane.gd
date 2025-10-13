extends CharacterBody2D

const JUMP_POWER: float = -350.0
@onready var animation_player: AnimationPlayer = $animation_player

var _gravity = ProjectSettings.get("physics/2d/default_gravity")

func _ready() -> void:
	print("Plane ready")
	print("Gravity: ", _gravity)

func jump() -> void:
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_POWER
		animation_player.play("jump")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += _gravity * delta
	else:
		velocity.y = 0
	jump()
	move_and_slide()
	