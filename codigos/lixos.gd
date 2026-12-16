extends Area2D

@onready var coleta: AudioStreamPlayer = $coleta



func pega_lixos():
	var nome = get_tree().get_first_node_in_group("nome")
	if nome:
		nome.lixos_quantidade += 1
		print(nome.lixos_quantidade)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_body_entered(body: Node2D) -> void:
	set_deferred("monitoring", false)
	visible = false
	
	pega_lixos()
	coleta.play()
	
	await coleta.finished
	
	queue_free()
	
	
	
	
