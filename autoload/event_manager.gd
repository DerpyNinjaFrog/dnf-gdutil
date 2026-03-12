extends Node

## List of events
var events: Dictionary[StringName, Event] = {}

func create_event(event: StringName):
	if event in events: return
	events[event] = Event.new()

func trigger_event(event: StringName, args: Array = []):
	if not event in events: return
	events[event].trigger(args)

func link_event(event: StringName, callable: Callable):
	if not event in events: return
	events[event].link(callable)

func add_trigger(event: StringName, sig: Signal):
	if not event in events: return
	events[event].add_trigger(sig)

func get_event(event: StringName) -> Event:
	return events.get(event)
