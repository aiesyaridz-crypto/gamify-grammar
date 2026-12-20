extends Area2D

var player_di_dekat: bool = false

# Pastikan nama node Label sama sebiji dengan kat panel Scene

@onready var label: Label = $"../Label"

func _ready() -> void:
	# Pastikan label disorokkan masa game baru mula
	label.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player_di_dekat = true
		label.visible = true # Munculkan label bila watak dekat!

func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		player_di_dekat = false
		label.visible = false # Sorokkan balik bila watak pergi jauh!

func _process(delta: float) -> void:
	if player_di_dekat and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://dalam_rumah.tscn")
