extends Node2D

const CHILL_LOFI = preload('uid://crkq2n3sbumkd')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioManager.add_constant_player('default', CHILL_LOFI)
