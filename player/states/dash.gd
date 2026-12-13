class_name PlayerStateDash extends PlayerState
#region /// state references
const DASH_AUDIO = preload("uid://bo6x177oqhtja")
@export var duration: float = 0.25
@export var speed: float = 300.0
@export var effect_delay: float = 0.05
var dir: float = 1.0
var time: float = 0.0
var effect_time: float = 0.0
#endregion
@onready var damage_area: DamageArea = %DamageArea

func init() -> void:
	pass

func enter() -> void:
	time = duration
	effect_time = 0
	damage_area.make_invulnerable(duration)
	get_dash_direction()
	Audio.play_spatial_sound(DASH_AUDIO, player.global_position)
	player.gravity_mulitplier = 0.0
	player.velocity.y = 0.0
	player.dash_count += 1
	player.animation_player.play("dash")
	player.sprite.tween_color(duration)
	pass

func exit() -> void:
	player.gravity_mulitplier = 1.0
	pass


func handle_input(_event: InputEvent) -> PlayerState:
	if _event.is_action_pressed("action") and player.can_morph():
		return ball
	return next_state

func process(_delta: float) -> PlayerState:
	time -= _delta
	if time <= 0:
		if player.is_on_floor():
			return idle
		else:
			return fail
	effect_time -= _delta
	if effect_time < 0:
		effect_time = effect_delay
		player.sprite.ghost()
	return next_state
	
func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = (speed * (time / duration) + speed) * dir
	return next_state


func get_dash_direction() -> void:
	dir = 1.0
	if player.sprite.flip_h == true:
		dir = -1.0
	pass
