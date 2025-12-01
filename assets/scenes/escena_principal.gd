extends Node2D

@export var towers : PackedScene
@export var enemy_escene : PackedScene
var hud_instance : Node = null
var Built_Mode := false
var score := 400
var build_box = false
var grid_size = 16

func _ready() -> void:
	hud_instance = $HUD
	var high_score_label = hud_instance.get_node("HighScore")
	high_score_label.text = "Points: " + str(score)
	$HUD.connect("build_box", _on_build_box)
	$HUD.connect("shop", _shop)
	

func conect():
	#This connect the signal for every enemy (i guess)
	connect("died", update_score)

func _physics_process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var grid_pos = Vector2(round(mouse_pos.x / grid_size) * grid_size,round(mouse_pos.y / grid_size) * grid_size)
	if build_box:
		$Build/box.global_position = grid_pos - Vector2(8,8)
	else:
		$Build/box.global_position = Vector2(-240, 90)
	
	if build_box and Input.is_action_just_pressed("ui_left_click") and score >= 200:
		var box_instance = towers.instantiate()
		add_child(box_instance)
		box_instance.position = grid_pos - Vector2(8,8)
		score -= 200
		buy()

func losing():
	var HighScore = hud_instance.get_node("HighScore")
	score -= 400
	HighScore.text = "Points: " + str(score)

func update_score():
	var HighScore = hud_instance.get_node("HighScore")
	score += 50
	HighScore.text = "Points: " + str(score)

func buy():
	var HighScore = hud_instance.get_node("HighScore")
	HighScore.text = "Points: " + str(score)

func _on_build_box():
	build_box = true

func _shop():
	build_box = false
