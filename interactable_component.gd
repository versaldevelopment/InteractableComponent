class_name InteractionComponent
extends Area3D

const CAN_INTERACT := "canInteract"
const ON_INTERACT := "onInteract"

var parent: Node
var parent_canInteractFn: Callable = func(_src): return true
var parent_onInteractFn: Callable = func(_src): return

func _ready() -> void:
	parent = get_parent()
	input_ray_pickable = true

	if parent != null:
		if parent.has_method(CAN_INTERACT):
			parent_canInteractFn = Callable(parent, CAN_INTERACT)
		if parent.has_method(ON_INTERACT):
			parent_onInteractFn = Callable(parent, ON_INTERACT)

	# Liga o clique do rato diretamente por código (sem aba Sinais)
	if not input_event.is_connected(_on_input_event):
		input_event.connect(_on_input_event)

func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
			_on_interact(null)

func _on_interact(src) -> void:
	if not parent_canInteractFn.call(src):
		return
	parent_onInteractFn.call(src)
