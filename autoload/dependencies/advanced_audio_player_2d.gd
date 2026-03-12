extends AudioStreamPlayer2D

class_name AdvancedAudioPlayer2D

## Adds methods to [AudioStreamPlayer2D] that return [member self] to allow method chaining for simplified calls.

## Plays [member AudioStreamPlayer2D.stream] from [param from_position] and deletes it after it finishes.
func play_oneshot(from_position: float = 0.0) -> void:
	play(from_position)
	finish()

## Sets [member volume_db] to [param _volume_db].
func set_volume(_volume_db: float) -> AdvancedAudioPlayer2D:
	volume_db = _volume_db
	return self

## Sets [member pitch_scale] to [param _pitch_scale].
func set_pitch(_pitch_scale: float) -> AdvancedAudioPlayer2D:
	pitch_scale = _pitch_scale
	return self

## Sets [member AudioStreamPlayer2D.bus] to [param _bus].
func set_audio_bus(_bus: StringName) -> AdvancedAudioPlayer2D:
	bus = _bus
	return self

## Sets [member AudioStreamPlayer2D.stream] to [param _stream].
func set_audio_stream(_stream: AudioStream) -> AdvancedAudioPlayer2D:
	stream = _stream
	return self

## Picks a random stream from [param streams], sets [member AudioStreamPlayer2D.stream] to it.
func set_random_stream(streams: Array[AudioStream]) -> AdvancedAudioPlayer2D:
	stream = streams.pick_random()
	return self

## Sets [member AudioStreamPlayer2D.pitch_scale] to a random value between [param min_pitch] and [param max_pitch].
func set_random_pitch(min_pitch: float, max_pitch: float) -> AdvancedAudioPlayer2D:
	pitch_scale = randf_range(min_pitch, max_pitch)
	return self

## Sets [member AudioStreamPlayer2D.volume_db] to a random value between [param min_volume] and [param max_volume].
func set_random_volume(min_volume: float, max_volume: float) -> AdvancedAudioPlayer2D:
	volume_db = randf_range(min_volume, max_volume)
	return self
 
## Fades [member AudioStreamPlayer2D.volume_db] to [param final_value] with [param duration], ease type of [param ease], and transition type of [param trans].
func fade(final_value: float = -64.0, duration: float = 1.0, ease_type: Tween.EaseType = Tween.EASE_IN, trans: Tween.TransitionType = Tween.TRANS_LINEAR) -> AdvancedAudioPlayer2D:
	var tween = create_tween().tween_property(self, 'volume_db', final_value, duration).set_ease(ease_type).set_trans(trans)
	await tween.finished
	return self

## Waits for [member AudioStreamPlayer2D.stream] to finish then deletes itself
func finish() -> void:
	await finished
	queue_free()
