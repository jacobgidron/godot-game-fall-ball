extends StaticBody2D

@onready var path_2d: Path2D = $Path2D
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

func _ready() -> void:
	# 1. Get the Curve2D resource from Path2D
	var curve: Curve2D = path_2d.curve
	
	# 2. Tessellate the curve into a series of points 
	# (adjust the tolerance if the curve isn't smooth enough)
	var baked_points: PackedVector2Array = curve.tessellate(5, 4.0)
	
	# 3. Apply the points directly to the collision polygon
	collision_polygon_2d.polygon = baked_points
