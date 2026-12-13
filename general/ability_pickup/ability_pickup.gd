@tool
@icon("res://general/icons/ability_pickup.svg")
class_name AbilityPickup extends Node2D

enum Type {DOUBLE_JUMP, DASH, GROUND_SLAM, MORP}
@export var  type: Type = Type.DOUBLE_JUMP:
	set(value):
		type = value
		_set_animation()
@onready var ability_anim: AnimationPlayer = %AbilityAnim
@onready var orb_anim: AnimationPlayer = %OrbAnim
@onready var ability_sprite: Sprite2D = %AbilitySprite
@onready var orb_sprite: Sprite2D = %OrbSprite
@onready var breakable: Breakable = %Breakable


func _ready() -> void:
	_set_animation()
	if Engine.is_editor_hint():
		return
	if SaveManager.persistent_data.get_or_add(get_ability_anim(), "") == "acquire":
		queue_free()
		return 
	breakable.destoryed.connect(_on_breakable_destoryed)
	breakable.damage_taken.connect(_on_damage_taken)
	pass 

func _set_animation() -> void:
	if not ability_anim:
		ability_anim = %AbilityAnim
	ability_anim.play( get_ability_anim())
	pass

func _on_breakable_destoryed() -> void:
	SaveManager.persistent_data[get_ability_anim()] = "acquire"
	_reward_ability()
	orb_anim.play("destory")
	await orb_anim.animation_finished 
	queue_free()
	pass

func _reward_ability() -> void:
	var player: Player = get_tree().get_first_node_in_group("Player")
	match type:
		Type.DOUBLE_JUMP:
			player.double_jump = true
		Type.DASH:
			player.dash = true
		Type.GROUND_SLAM:
			player.ground_slam = true
		Type.MORP:
			player.morph_roll = true
			
	pass

func _on_damage_taken() -> void:
	print(orb_sprite.frame)
	orb_sprite.frame += 1
	pass

func get_ability_anim() -> String:
	match type:
		Type.DOUBLE_JUMP:
			return "double_jump"
		Type.DASH:
			return "dash"
		Type.GROUND_SLAM:
			return "ground_slam"
		Type.MORP:
			return "morph_roll"
	return ""
