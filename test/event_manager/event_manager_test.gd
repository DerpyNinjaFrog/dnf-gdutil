extends Node2D

@onready var button: Button = $Button

var potat: Event = Event.new()

func _ready() -> void:
	EventManager.create_event('button_focused')
	EventManager.link_event('button_focused', _on_button_focused.bind(button))
	
	EventManager.create_event('button_pressed')
	EventManager.link_event('button_pressed', _on_button_pressed)
	
	EventManager.add_trigger('button_focused', button.focus_entered)
	EventManager.add_trigger('button_pressed', button.pressed)
	
##	EventManager.register_event('button_focus', )
#	EventManager.create_event('button_focus')
#	EventManager.link_event('button_focus', _on_button_focus)
#
#	EventManager.create_event('button_pressed')
#	EventManager.link_event('button_pressed', _on_button_pressed)
#
#	EventManager.register_event('button_focus', button.focus_entered, [button])
#	EventManager.register_event('button_pressed', button.pressed, [button])


func _on_button_focused(button_focused: Button):
	print(button_focused.name + ' focused')
#
func _on_button_pressed():
	print('*click*')
