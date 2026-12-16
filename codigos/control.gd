extends Control

@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	Globals.segundos += 1
	if Globals.segundos == 60:
		Globals.minutos += 1
		Globals.segundos = 0
	
	print(Globals.minutos, ":" ,Globals.segundos)
