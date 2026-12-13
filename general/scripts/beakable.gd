@tool
@icon("res://general/icons/breakable.svg")
class_name Breakable extends Node2D
signal destoryed
signal damage_taken
@export var hp: float = 3.0
@export var fixed_hit_count: bool = false

@export_category("Particles")
@export var emission_offset: Vector2 = Vector2.ZERO
@export var hit_particles: Array[HitParitcleSettings]
@export var destory_particles: Array[HitParitcleSettings]

@export_category("Audio")
@export var hit_audio: AudioStream = preload("uid://brhlig7gcdnh0")
@export var destory_audio: AudioStream = preload("uid://4hyxueoykd6")


func _ready() -> void:
	if Engine.is_editor_hint(): 
		return
	for c in get_children():
		if c is DamageArea:
			c.damage_taken.connect(_on_damage_taken)
	pass 


func _on_damage_taken(attack_area: AttackArea) -> void:
	if fixed_hit_count:
		hp -= 1
	else:
		hp -= attack_area.damage
	var dir: Vector2 = Vector2(1, -1)
	if attack_area.global_position.x > global_position.x:
		dir.x *= -1
	var pos: Vector2 = global_position + emission_offset
	
	if hp > 0:
		damage_taken.emit()
		Audio.play_spatial_sound(hit_audio, pos)
		for h in hit_particles:
			VisualEffects.hit_particles(pos, dir, h)
	else:
		destoryed.emit()
		Audio.play_spatial_sound(destory_audio, pos)
		for d in destory_particles:
			VisualEffects.hit_particles(pos, dir, d)
		clear_collision()
		var tween: Tween = create_tween()
		tween.tween_property(self, "modulate", Color(modulate, 0), 0.2)
		await tween.finished
		queue_free()
	pass


func  clear_collision() -> void:
	for c in get_children():
		if c is StaticBody2D:
			c.queue_free()

func _get_configuration_warnings() -> PackedStringArray:
	if get_damage_area() == false:
		return ["Require a DamageArea Node"]
	else:
		return []

func  get_damage_area() -> bool:
	for c in get_children():
		if c is DamageArea:
			return true
	return false
