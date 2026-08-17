extends Area

export(Vector3) var dir = Vector3(0, 1, 0)
export(float) var jump_force = 15.0
var jump_sound

func _ready():
	connect("body_entered", self, "_on_body_entered")
	jump_sound = $JumpSound

func _on_body_entered(body):
	if body.has_method("boost"):
		var jump = dir.normalized() * jump_force
		
		jump_sound.play()
		body.boost(jump)
