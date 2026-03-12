class_name Event

var callables: Array[Callable]
var triggers: Array[Signal]

var last_triggered_by: Object

func trigger(args: Array = []):
	for callable in callables:
		callable.callv(args)
#	callables.map( func(a): a.callv(args); return '' )

func link(callable: Callable) -> void:
	if is_linked(callable): return
	callables.append(callable)

func unlink(callable: Callable) -> void:
	if not is_linked(callable): return
	callables.erase(callable)

func is_linked(callable: Callable) -> bool:
	return callable in callables

func add_trigger(sig: Signal):
	if sig in triggers: return
	sig.connect(trigger)
	triggers.append(sig)
	#for callable in callables:
		#sig.connect(callable)

func remove_trigger(sig: Signal):
	if not sig in triggers: return
	triggers.erase(sig)
	sig.disconnect(trigger)
	#for callable in callables:
		#sig.disconnect(callable)
