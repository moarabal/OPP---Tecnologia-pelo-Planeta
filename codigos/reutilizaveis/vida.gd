class_name VidaComponente
extends Node

signal morreu
signal vida_mudou(nova_quantia)

@export var vida_max:= 3.0
var vida_atual: float

func ready():
	vida_atual = vida_max
	
func dano(num_dano:int):
	vida_atual-=num_dano
	vida_mudou.emit(vida_atual)
	
	if vida_atual<=0:
		morreu.emit()
