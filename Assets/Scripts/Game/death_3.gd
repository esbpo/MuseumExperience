extends Node3D

var timer: Timer = Timer.new()

func _ready() -> void:
	add_child(timer)
	timer.start(3.5)
	timer.one_shot = true
	await timer.timeout
	ActivateDeathScene()
	
func ActivateDeathScene():
	$Player.max_look_angle = 10
	$finished_snake_animation.show()
	$finished_snake_animation/AnimationPlayer.play("Armature")
	await $finished_snake_animation/AnimationPlayer.animation_finished
	$Player.Die("hose")
