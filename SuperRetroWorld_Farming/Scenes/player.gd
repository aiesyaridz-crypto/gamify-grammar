extends CharacterBody2D

@export var speed: float = 400.0
@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	
	# Pusingkan karakter bila jalan kiri atau kanan
	if direction.x != 0:
		sprite.flip_h = direction.x < 0
		
	move_and_slide()
