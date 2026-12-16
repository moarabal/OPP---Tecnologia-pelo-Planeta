extends Control

@onready var timer: Timer = $Timer

var minutos = 0
var segundos = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	segundos += 1
	if segundos == 60:
		minutos += 1
		segundos = 0
	
	print(minutos, ":" ,segundos)
