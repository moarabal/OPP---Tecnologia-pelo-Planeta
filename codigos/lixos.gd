extends Area2D

@onready var coleta: AudioStreamPlayer = $coleta
@export var textura: Texture2D
@onready var sprite_2d: Sprite2D = $Sprite2D





func _ready() -> void:
	if textura != null:
		sprite_2d.texture = textura
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_body_entered(body: Node2D) -> void:

	set_deferred("monitoring", false)
	visible = false

	Globals.lixos+=1
	coleta.play()
	
	await coleta.finished
	
	queue_free()
	
	if Globals.lixos == 13:
		Globals.Tminutos = Globals.minutos
		Globals.Tsegundos = Globals.segundos
	
	print(Globals.lixos)
	
	
	
	
