class_name Enemy
extends CharacterBody2D

@export var LP := 0.0 #Basic Enemys have 100 Life Points
@onready var agent = $NavigationAgent2D
@onready var goal = get_tree().get_first_node_in_group("goal").position
@export var speed = 100.0
var is_dead := false
signal died

func _ready() -> void:
	agent.target_position = goal


func _physics_process(_delta) -> void:
	if agent.is_navigation_finished():
		return
	var next = agent.get_next_path_position()
	var direction = (next - global_position).normalized()
	velocity = direction * speed
	move_and_slide()

	if LP <= 0 and not is_dead:
		is_dead = true
		call_deferred("die")

func die():
	emit_signal("died", self)
	$"../..".update_score()
	queue_free()
func win():
	$"../..".losing()
	queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("goal"):
		win()
