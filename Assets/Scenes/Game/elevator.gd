# moving_platform.gd (on an AnimatableBody3D)
extends Node3D
var target: Vector3
var targetdooropen: Vector3
var targetdoorclose: Vector3
var close = false
var activated = false
var bodies_entered = 0

func _ready() -> void:
	target = global_position + Vector3(0,100,0)
	targetdooropen = $entrence.position + Vector3(2,0,0)
	targetdoorclose = $entrence.position
	$safe/CollisionShape3D.disabled = true
	
	
func _physics_process(delta):
	if close:
		$entrence.position = $entrence.position.move_toward(targetdoorclose, delta*0.4)
		
	else:
		$entrence.position = $entrence.position.move_toward(targetdooropen, delta*0.7)
		
		
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D and not activated:
		$safe/CollisionShape3D.disabled = false
		await get_tree().create_timer(2.0).timeout
		activated = true
		close=true
		close_door_sequence()
		
		
func close_door_sequence():
	while $entrence.position.distance_to(targetdoorclose) > 0.01:
		#await get_tree().create_timer(2.0).timeout
		await get_tree().physics_frame
	
	await get_tree().create_timer(3.0).timeout
	
	await move_object(target)
	
	$safe/CollisionShape3D.disabled = true
	
	await get_tree().create_timer(2.0).timeout
	
	close = false
	$safe/CollisionShape3D.disabled = true
	
func move_object(destination: Vector3):
	while global_position.distance_to(destination) > 0.05:
		global_position = global_position.move_toward(destination, 7.0 * get_process_delta_time())
		
		await get_tree().process_frame
	global_position = destination
	
	
	
	
	
	
	
	
var attacking_heart: bool = false
var attack_heart: bool = false
var heart_attack_timer: Timer = Timer.new()
var damage_tick_timer: Timer = Timer.new()

	func HeartAttackBegin() -> void:
	heart_attack_timer.start(1)
	damage_tick_timer.start(1)
	attacking_heart = true
	
func AttackHeart() -> void:
	heart_durability -= 1
	damage_layer.visible = true
	
func SwitchTimer():
	attack_heart = true
	
func _process(_delta: float) -> void:
	if attacking_heart and attack_heart:
		attack_heart = false
		AttackHeart()
		
		if heart_durability <= 0:
			attacking_heart = false
			player.Die("defibrillator")
	
	# Modulate the damage colour
	damage_style.border_color = Color(0.788, 0.0, 0.0, clampf(clampf(.3/(abs(damage_tick_timer.time_left - .5)+0.001), 0, 1)-0.4, 0,1))
	damage_layer.add_theme_stylebox_override("panel", damage_style)
