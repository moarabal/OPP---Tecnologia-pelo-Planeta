extends CharacterBody2D

@onready var remote_transform_2d: RemoteTransform2D = $RemoteTransform2D
@onready var player_sprite: Sprite2D = $player_sprite
@onready var passos: AudioStreamPlayer = $passos
@onready var timer: Timer = $Timer

#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0
var time: float = 0

const max_speed = 4000.0
const acel = 4000.0
const friction = 2800.0
func _ready() -> void:

	var camera = get_tree().get_first_node_in_group("camera_principal")
	remote_transform_2d.remote_path = camera.get_path()


func _physics_process(delta: float) -> void:
	player_movement(delta)
	
	move_and_slide()


func player_movement(delta) -> void:
	
	var input = Vector2.ZERO
	
	input.x = Input.get_axis("esquerda", "direita")
	input.y = Input.get_axis("cima","baixo")
	
	input = input.normalized()
	
	
	
	
	if input :
		velocity += (input * acel * delta)
		velocity = velocity.limit_length(max_speed)
		wobble(delta)
		
		if timer.is_stopped():
			passos.play()
			timer.start()
		
	else:
		if velocity.length()>(friction*delta):
			velocity-= velocity.normalized() * (friction*delta)
		else:
			velocity = Vector2.ZERO
			player_sprite.rotation = 0
			
			
func wobble(delta) -> void:
	player_sprite.rotation = sin(time*10)*0.1
	time += delta
