extends Node2D

const GRASS_EFFECT = preload("res://effects/grass_effect.tscn")

@onready var hurtbox: Hurtbox = $Hurtbox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hurtbox.hurt.connect(_on_hurt)

func _on_hurt(_hitbox: Hitbox):
	var effect_instance = GRASS_EFFECT.instantiate()
	effect_instance.global_position = global_position
	get_tree().current_scene.add_child(effect_instance)
	queue_free()
