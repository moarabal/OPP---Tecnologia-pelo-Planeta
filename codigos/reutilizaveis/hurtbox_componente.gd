class_name HurtboxComponente
extends Area2D

@export var vida_componente: VidaComponente

func machucou(num_dano:int):
	if vida_componente:
		vida_componente.dano(num_dano)
