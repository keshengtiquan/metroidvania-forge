class_name PlayerSprite extends Sprite2D

var tween: Tween

func _ready() -> void:
	pass 
	

func tween_color(durction: float = 0.5, color: Color = Color(0.0, 1.5, 0.95)) -> void:
	if tween:
		tween.kill()
	modulate = color
	tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, durction)
	pass 


func ghost() -> void:
	var effect: Node2D = Node2D.new()
	var player: Node2D = get_parent()
	player.add_sibling(effect)
	effect.z_index = 1
	effect.global_position = player.global_position
	effect.modulate = Color(0.0, 1.5, 0.95, 0.75)
	
	var sprite_copy: Sprite2D = duplicate()
	effect.add_child(sprite_copy)
	
	var t: Tween = create_tween()
	t.tween_property(effect, "modulate", Color(1,1,1, 0), 0.2)
	t.chain().tween_callback(effect.queue_free)
	pass
