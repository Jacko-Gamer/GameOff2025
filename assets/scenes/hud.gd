extends Control

var animation = true
signal build_box
signal shop

func _physics_process(_delta: float) -> void:
	if animation == false:
		$GridContainer.position.y -= 3.8
	elif animation == true:
		$GridContainer.position.y += 3.8

	if $GridContainer.position.y <= 33:
		$GridContainer.position.y = 33
	if $GridContainer.position.y >= 145:
		$GridContainer.position.y = 145

func _on_button_pressed() -> void:
	if animation == true:
		animation = false
	else:
		animation = true
	emit_signal("shop")


func _on_button_2_pressed() -> void:
	emit_signal("build_box")
