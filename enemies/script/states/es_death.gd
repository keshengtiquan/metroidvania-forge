class_name ESDeath
extends EnemyState

#@export var animation_name: String = "idle"
#var state_machine: EnemyStateMachine
#var enemy: Enemy
#var blackboard: BlackBoard
@export var knockback_strength: float = 100
var vel_x: float = 0
var duration: float = 0
var timer: float = 0
@export_category("Audio")
@export var death_audio: AudioStream


func enter() -> void: 
	var anim = animation_name if animation_name else "death"
	enemy.play_animation(anim)
	Audio.play_spatial_sound(death_audio , enemy.global_position)
	duration = enemy.animation.current_animation_length
	timer = 0
	_calc_velocity(blackboard.damage_source)
	blackboard.damage_source = null
	blackboard.can_decide = false
	
	await enemy.animation.animation_finished
	enemy.queue_free()
	pass
	
func re_enter() -> void: 
	
	pass
func exit() -> void: 
	
	pass
func physics_update(delta: float) -> void: 
	timer += delta 
	enemy.velocity.x = vel_x * ( 1 - timer / duration)
	if timer > duration:
		blackboard.can_decide = true
	pass

func _calc_velocity(a: AttackArea) -> void:
	vel_x = 1
	if a.global_position > enemy.global_position: 
		vel_x = -1
	vel_x *= knockback_strength
	pass
