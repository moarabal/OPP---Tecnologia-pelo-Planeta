extends Node2D

var lixos_quantidade = 0

func _ready() -> void:
	$fade_transitions/AnimationPlayer.play("fade_out")


func _process(delta: float) -> void:
	if Globals.lixos == 13:
		get_tree().change_scene_to_file("res://niveis/cena_pabens.tscn")


func _on_timer_timeout() -> void:
	pass 
