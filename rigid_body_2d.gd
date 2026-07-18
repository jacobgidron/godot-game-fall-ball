extends RigidBody2D

@export var acceleration: float = 1500.0
@export_range(0, 2, 0.05)  var tilt_sensitivity: float  = 1

func _physics_process(delta: float) -> void:
	# Get input vector (-1 to 1) for movement
	var input_vector = get_tree().current_scene.tilt
	
	#var input_vector = 
	# The X-axis represents side-to-side tilting
	var tilt_x: float = input_vector.x
	# The Y-axis represents forward/backward tilting
	var tilt_y: float = input_vector.y
		# Move your player based on the tilt
	var movement_vector = Vector2.ZERO
	movement_vector.x = tilt_x * tilt_sensitivity * delta
	movement_vector.y = tilt_y * tilt_sensitivity * delta
	
	# Apply continuous acceleration force (mass is handled automatically)
	apply_central_force(movement_vector * acceleration)
