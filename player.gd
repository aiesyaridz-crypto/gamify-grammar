extends CharacterBody2D

@export var speed: float = 120.0

@onready var sprite: Sprite2D = $AvatarRemovebg

func _physics_process(delta: float) -> void:
	# Ambil input dari kekunci WASD
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# Gerakkan watak
	velocity = direction * speed
	move_and_slide()
	
	# Pusingkan gambar watak ikut arah kiri/kanan
	if direction.x < 0:
		sprite.flip_h = true
	elif direction.x > 0:
		sprite.flip_h = false


func _on_pintu_rumah_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_pintu_rumah_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
