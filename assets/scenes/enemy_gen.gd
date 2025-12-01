extends Node2D

@export var EnemyBasic: PackedScene
@export var spawn_interval: float = 2.5

func _ready() -> void:
	spawn_enemies()

func spawn_enemies() -> void:
	while true:
		await get_tree().create_timer(spawn_interval).timeout
		var enemy_instance = EnemyBasic.instantiate()
		add_child(enemy_instance)
		enemy_instance.position = position
