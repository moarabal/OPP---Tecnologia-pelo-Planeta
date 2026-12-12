class_name HitboxComponente
extends Area2D

@export var num_dano := 1.0

func _init():
	area_entered.connect(_on_area_entered)

func _on_area_entered(area):
	if area is HurtboxComponente:
		area.machucou(num_dano)
