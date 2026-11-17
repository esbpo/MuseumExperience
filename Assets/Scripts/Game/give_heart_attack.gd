extends StaticBody3D

var attacking_heart: bool = false
var attack_heart: bool = false
var heart_attack_timer: Timer = Timer.new()
var damage_tick_timer: Timer = Timer.new()
var heart_durability: int = 10
@onready var player: CharacterBody3D = $"../Player"
@onready var damage_layer: Panel = $"../DamageLayer/Panel"
@onready var damage_style: StyleBoxFlat = damage_layer.get_theme_stylebox("panel")

func callback() -> void:
	if not attacking_heart:
		add_child(heart_attack_timer)
		add_child(damage_tick_timer)
		heart_attack_timer.connect("timeout", SwitchTimer)
		HeartAttackBegin()
		remove_child($PlayerInteractables)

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
