extends Button

const BUTTON_PRESSED_SOUND = preload('res://assets/audio/sfx/button_pressed_sound.wav')
const BUTTON_HOVER_SOUND = preload('res://assets/audio/sfx/button_hover_sound.wav')

func _pressed() -> void:
	AudioManager.play_stream(BUTTON_PRESSED_SOUND)

func _hovered() -> void:
	AudioManager.play_stream(BUTTON_HOVER_SOUND)

func _focused() -> void:
	AudioManager.play_stream(BUTTON_HOVER_SOUND)
