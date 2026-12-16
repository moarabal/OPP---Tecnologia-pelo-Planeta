extends Node

@onready var lixos_counter: Label = $CanvasLayer/Control/MarginContainer/lixos/Lixos_counter
@onready var timer_counter: Label = $CanvasLayer/Control/MarginContainer/tempo/timer_counter


# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	lixos_counter.text = str("%02d" % Globals.lixos) + "/todos"
	lixos_counter.text = str("%02d" % Globals.minutos, ":", "%02d" % Globals.segundos)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	lixos_counter.text = str("%02d" % Globals.lixos) + "/todos"
	lixos_counter.text = str("%02d" % Globals.minutos, ":", "%02d" % Globals.segundos)
