extends Node

var meshes: Dictionary = {
	"can": preload("res://Assets/Resources/Meshes/can.tres"),
	"defibrillator": preload("res://Assets/Resources/Meshes/defibrillator.tres"),
	"flatscreen": preload("res://Assets/Resources/Meshes/flatscreen.tres"),
	"hose": preload("res://Assets/Resources/Meshes/hose.tres"),
	"gas_mask": preload("res://Assets/Resources/Meshes/gas_mask.tres"),
	"black_bull": preload("res://Assets/Resources/Meshes/black_bull.tscn")
}

var operas: Dictionary = {
	1: preload("res://Assets/Resources/Sounds/1La traviata Act III Teneste la promessa... Addio, del passato bei sogni ridenti.mp3"),
	2: preload("res://Assets/Resources/Sounds/2Tosca - Vissi d'arte (Angela Gheorghiu, The Royal Opera).mp3"),
	3: preload("res://Assets/Resources/Sounds/3Ave Maria Otello, G. Verdi - Maria Callas (Most angelic and expressive Desdemona!).mp3")
}

func _ready() -> void:
	pass
