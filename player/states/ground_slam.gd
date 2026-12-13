class_name PlayerStateGroundSlam extends PlayerState
#region /// state references
@export var velocity: float = 400
@export var effect_delay: float = 0.075
var effect_timer: float = 0
const DASH_AUDIO = preload("uid://bo6x177oqhtja")
const BOOM_AUDIO = preload("uid://1otf7wdc8oip")
@onready var damage_area: DamageArea = %DamageArea
@onready var ground_slam_shape_cast: ShapeCast2D = %GroundSlamShapeCast
const HIT_WOOD_LARGE = preload("uid://bm6vw01fksvwb")
const HIT_WOOD_MEDIUM = preload("uid://c5536voaat8fb")
const HIT_WOOD_SMALL = preload("uid://bs37kalo1ik2a")
const BREAK_WOOD_AUDIO = preload("uid://4hyxueoykd6")
@onready var ground_slam_attack_area: AttackArea = %GroundSlamAttackArea

#endregion

func init() -> void:
	pass

func enter() -> void:
	player.animation_player.play("ground_slam")
	player.sprite.tween_color()
	Audio.play_spatial_sound(DASH_AUDIO, player.global_position)
	damage_area.start_invulnerable()
	ground_slam_attack_area.set_active()
	pass

func exit() -> void:
	VisualEffects.camera_shake(10.0)
	VisualEffects.land_dust(player.global_position)
	VisualEffects.hit_dust(player.global_position)
	Audio.play_spatial_sound(BOOM_AUDIO, player.global_position)
	damage_area.end_invulnerable()
	ground_slam_attack_area.set_active(false )
	pass


func handle_input(_event: InputEvent) -> PlayerState:

	return next_state

func process(_delta: float) -> PlayerState:
	check_collosion(_delta)
	effect_timer -= _delta
	if effect_timer < 0:
		effect_timer = effect_delay
		player.sprite.ghost()
	return next_state
	
func physics_process(_delta: float) -> PlayerState:
	player.velocity = Vector2(0, velocity)
	if player.is_on_floor():
		if not check_collosion(_delta):
			return idle
	return next_state

func check_collosion(delta: float) -> bool:
	ground_slam_shape_cast.target_position.y = velocity * delta + 2
	ground_slam_shape_cast.force_shapecast_update()
	if ground_slam_shape_cast.is_colliding():
		for i in ground_slam_shape_cast.get_collision_count():
			var c = ground_slam_shape_cast.get_collider(i)
			var pos: Vector2 = ground_slam_shape_cast.get_collision_point(i)
			VisualEffects.hit_dust(pos)
			VisualEffects.camera_shake()
			if c.get_parent() is Breakable:
				var b: Breakable = c.get_parent()
				b.queue_free()
				Audio.play_spatial_sound(b.destory_audio, pos)
				for p in b.destory_particles:
					VisualEffects.hit_particles(pos, Vector2.DOWN, p)
			else:
				c.queue_free()
				VisualEffects.hit_particles(pos, Vector2.DOWN, HIT_WOOD_LARGE)
				VisualEffects.hit_particles(pos, Vector2.DOWN, HIT_WOOD_MEDIUM)
				VisualEffects.hit_particles(pos, Vector2.UP, HIT_WOOD_SMALL)
				Audio.play_spatial_sound(BREAK_WOOD_AUDIO, pos)
			
		return true
	return false
