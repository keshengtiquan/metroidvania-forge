extends Node
const DUST_EFFECT = preload("uid://bdeirhy1k01kf")
signal camera_shook(strength: float)
const HIT_PARITCLES = preload("uid://bxpwb40f3pihh")

# 扬尘效果
# 创建一个扬尘效果的实列，返回给另一个函数
func _create_dust_effect(pos: Vector2) -> DustEffect:
	# 创建实例
	var dust: DustEffect = DUST_EFFECT.instantiate()
	# 添加到场景
	add_child(dust)
	# 确定位置
	dust.global_position = pos
	# 返回
	return dust

func jump_dust(pos: Vector2) -> void:
	var dust: DustEffect = _create_dust_effect(pos)
	dust.start(DustEffect.TYPE.JUMP)

func land_dust(pos: Vector2) -> void:
	var dust: DustEffect = _create_dust_effect(pos)
	dust.start(DustEffect.TYPE.LAND)

func hit_dust(pos: Vector2) -> void:
	var dust: DustEffect = _create_dust_effect(pos)
	dust.start(DustEffect.TYPE.HIT)

func hit_particles(pos: Vector2, dir: Vector2, settings: HitParitcleSettings) -> void:
	var p: HitParitcles = HIT_PARITCLES.instantiate()
	add_child(p)
	p.global_position = pos
	p.start(dir, settings)
	pass
	
func camera_shake(strength: float = 1.0) -> void:
	camera_shook.emit(strength)
	pass 
