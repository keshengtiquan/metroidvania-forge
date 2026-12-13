@icon("res://general/icons/decision_engine.svg")
# 决策引擎
class_name DecisionEngine extends Node

var enemy: Enemy
var current_state: EnemyState
var blackboard: BlackBoard


func _ready() -> void:
	while not enemy:
		await get_tree().process_frame
	enemy.change_dir(-1.0 if enemy.face_left_on_start else 1.0)
	pass

# 返回敌人状态
func decide() -> EnemyState:
	return null
