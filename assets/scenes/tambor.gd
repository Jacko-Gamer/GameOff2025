class_name Tower
extends Node2D

@export var fireRate := 0.0
@export var damage := 0.0
var attacking = false
var enemies_in_range : Array = []

func start_attack():
	
	if attacking:
		return
	attacking = true
	attack_loop() # empezamos el loop directamente


func stop_attack():
	if not attacking:
		return
	attacking = false
	$AnimationPlayer.play("idle")


func attack_loop():
	while attacking and not enemies_in_range.is_empty():
		# Reproducir animación y sonido
		$AnimationPlayer.play("attack")
		await await get_tree().create_timer(1.5).timeout
		$Audio.play()
		$AnimationPlayer.play("idle")

		# Atacar enemigos válidos
		for enemy in enemies_in_range:
			if not is_instance_valid(enemy):
				continue
			enemy.LP -= damage

		# Esperar el fireRate
		await get_tree().create_timer(fireRate).timeout

		# Limpiar lista de enemigos muertos (opcional)
		enemies_in_range = enemies_in_range.filter(func(e): return is_instance_valid(e))

		# Si ya no quedan enemigos, detener
		if enemies_in_range.is_empty():
			stop_attack()
			break

func _on_area_area_entered(area: Area2D) -> void:
	var enemy = area.get_parent()
	if enemy.is_in_group("enemy"):
		enemies_in_range.append(enemy)
		enemy.connect("died", Callable(self, "_on_enemy_died"))
	if enemies_in_range.size() == 1:
		start_attack()

func _on_enemy_died(enemy):
	enemies_in_range.erase(enemy)
	if enemies_in_range.is_empty():
		stop_attack()

func _on_area_area_exited(area: Area2D) -> void:
	var enemy = area.get_parent()
	enemies_in_range.erase(enemy)
	if enemies_in_range.is_empty():
		stop_attack()
