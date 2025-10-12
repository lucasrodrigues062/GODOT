extends Node2D
class_name MainScene

const EXPLODE = preload("res://assets/explode.wav")
const GEM = preload("res://Scenes/gem.tscn")
const MARGIN: float = 70.0
@onready var spawn_timer: Timer = $SpawnTimer
@onready var paddle: Paddle = $Paddle
@onready var score_sound: AudioStreamPlayer2D = $ScoreSound
@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var score_label: Label = $ScoreLabel

var _score: int = 0
static var _vp_r: Rect2

static func get_vpr() -> Rect2:
	return _vp_r

func _ready() -> void:
	update_viewport()
	get_viewport().size_changed.connect(update_viewport)

func update_viewport() -> void:
	_vp_r = get_viewport_rect()

func spawn_gem() -> void:
	var new_gem: Gem = GEM.instantiate()
	var x_pos: float = randf_range(
		_vp_r.position.x + MARGIN,
		_vp_r.end.x - MARGIN
	)
	new_gem.position = Vector2(x_pos, - MARGIN)
	new_gem.gem_off_screen.connect(_on_gem_off_screen)
	add_child(new_gem)



func freeze() -> void:
	background_music.stop()
	background_music.stream = EXPLODE
	background_music.play()
	spawn_timer.stop()
	paddle.set_process(false)
	for child in get_children():
		if child is Gem:
			child.set_process(false)



func _on_paddle_area_entered(area: Area2D) -> void:
	_score += 1
	score_label.text = "%03d" % _score
	
	if score_sound.playing == false:
		score_sound.position = area.position
		score_sound.play()



func _on_gem_off_screen() -> void:
	print("Game Over")
	freeze()


func _on_timer_timeout() -> void:
	spawn_gem()
