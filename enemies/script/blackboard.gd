# 资源面板
class_name BlackBoard extends Resource 

# 当前生命值
var health: float = 3.0
var target: Player = null
# 目标距离
var distance_to_target: float = -1
var can_decide: bool = true
var edge_detected: bool = false
# 伤害来源
var damage_source: AttackArea = null
var dir: float = 1.0

# params  敌人的位置
func update_distance_to_target(pos: Vector2) -> void:
	if target:
		distance_to_target = pos.distance_to(target.global_position)
	else: 
		distance_to_target = -1
	pass
