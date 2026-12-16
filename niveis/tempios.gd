extends Control

@onready var tempo: Label = $tempo
var button_type = null

func _ready() -> void:
	tempo.text = str("%02d" % Globals.minutos, ":", "%02d" % Globals.segundos)


func _process(delta: float) -> void:
	pass


func _on_next_pressed() -> void:
	get_tree().quit()
