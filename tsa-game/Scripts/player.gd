extends CharacterBody2D

const SPEED := 250.0

func handle_input() -> void:
	var dir := Vector2.ZERO

	# Read raw directional input
	if Input.is_action_pressed("ui_right"):
		dir.x = 1
	elif Input.is_action_pressed("ui_left"):
		dir.x = -1
	elif Input.is_action_pressed("ui_down"):
		dir.y = 1
	elif Input.is_action_pressed("ui_up"):
		dir.y = -1

	# Disable diagonal movement
	if dir.x != 0:
		dir.y = 0

	velocity = dir * SPEED

func _physics_process(delta: float) -> void:
	handle_input()
	move_and_slide()
