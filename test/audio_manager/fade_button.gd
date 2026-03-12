extends Button

@export var constant_player: StringName = 'default'
@export var pause: bool = true
@export var fade: Fade

enum Fade {
	IN = 0,
	OUT = -64
}

var player: AdvancedAudioPlayer

func _ready() -> void:
	await owner.ready
	player = AudioManager.get_constant_player(constant_player)

func _pressed() -> void:
	if pause and fade == Fade.IN:
		player.stream_paused = false
	await player.fade(fade)
	if pause and fade == Fade.OUT:
		player.stream_paused = true
		
