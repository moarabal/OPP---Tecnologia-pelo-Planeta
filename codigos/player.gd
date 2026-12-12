extends CharacterBody2D

@onready var remote_transform_2d: RemoteTransform2D = $RemoteTransform2D

#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0

func _ready() -> void:
	$VidaComponente.morreu.connect(on_morreu)
	var camera = get_tree().get_first_node_in_group("camera_principal")
	remote_transform_2d.remote_path = camera.get_path()

func on_morreu() -> void: queue_free()

func _physics_process(delta: float) -> void:
	
	
	move_and_slide()
