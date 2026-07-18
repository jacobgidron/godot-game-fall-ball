extends StaticBody2D


func _ready() -> void:
#	set all chield node to inherent nodes from path poligon
	var poligon = $Path2D.curve.get_baked_points()
	$Line2D.points = poligon
	$CollisionPolygon2D.polygon = poligon
	$Polygon2D.polygon = poligon
