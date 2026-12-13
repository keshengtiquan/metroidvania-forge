@icon("res://general/icons/state_machine.svg")
class_name EnemyStateMachine extends Node

var enemy: Enemy
var blackboard: BlackBoard
var states: Array[EnemyState]
var current_state: EnemyState :
	get():
		return states.front()
var prev_state: EnemyState:
	get():
		return states.get(1)

# 敌人中的第一个状态会被设置为默认状态
func setup(e: Enemy, b: BlackBoard) -> void:
	blackboard = b
	enemy = e
	for c in get_children():
		if c is EnemyState:
			c.enemy = e
			c.blackboard = b
			c.state_machine = self
			states.append(c)
	current_state.enter()
	pass

func change_state(new_state: EnemyState) -> void:
	if not new_state:
		return 
	if new_state == current_state:
		current_state.re_enter()
		return
	if current_state:
		current_state.exit()
	states.push_front(new_state)
	# current_state会自己变成第一个
	current_state.enter()
	if enemy:
		enemy.decision_engine.current_state = new_state
	states.resize(2)
	pass


func physics_update(_delta: float) -> void:
	if current_state:
		current_state.physics_update(_delta)
