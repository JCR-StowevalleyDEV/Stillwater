extends CharacterBody2D

# Movement speed measured in pixels per second.
@export var movement_speed: float = 200.0

# Downward acceleration in pixels per second.
@export var gravity: float = 980.0

# Initial upaward velocity when jumping.
@export var jump_velocity: float = -350.0


func _physics_process(_delta: float) -> void:

	# Apply gravity while the player is airborne.
	if not is_on_floor():
		velocity.y += gravity * _delta

	#Check whether player is attempting to jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Read horizontal input from the keyboard.
	var direction: float = Input.get_axis("ui_left", "ui_right")

	# Calculate horizontal movement velocity.
	velocity.x = direction * movement_speed

	# Apply movement and handle collisions.
	move_and_slide()
