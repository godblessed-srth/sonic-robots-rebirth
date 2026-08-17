extends Area

export(Vector3) var dir = Vector3(0, 0, -1)
export(float) var speed = 25.0

func _ready():
	connect("body_entered", self, "_on_body_entered")

func _on_body_entered(body):
	if body.has_method("boost"):
		var boost = speed * dir
		
		body.boost(boost)
