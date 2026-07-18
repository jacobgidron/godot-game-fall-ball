extends Node2D

var tilt: Vector3
func _physics_process(_delta: float) -> void:
	# Read the accelerometer data
	tilt = Input.get_accelerometer()
	$tiltTextLabel.text = str(tilt)
