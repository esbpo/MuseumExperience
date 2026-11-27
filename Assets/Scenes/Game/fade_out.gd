extends Node3D

var fading: bool = false
var fade_duration: float = 5.0
var fade_timer: float = 0.0

@onready var net_mesh: MeshInstance3D = $MeshInstance3D
@onready var area: Area3D = $MeshInstance3D/Area3D
@onready var screen: panel = $CanvasLayer/Panel

var material: StandardMaterial3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area.body_entered.connect(_on_body_entered)
	
	material = net_mesh.get_active_material(0).duplicate()
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	net_mesh.set_surface_override_material(0, material)
	
	screen.visible = false
	screen.modulate.a = 0.0
	
func _on_body_entered(body:Node3D) -> void:
	if body.is_in_groupe("player") and not fading:
		StartFade()
		
func StartFade() -> void:
	fading = true
	fade_timer = fade_duration
	
	BlinkEffect()
	
	
func BlinkEffect() -> void:
	screen.visible = true
	var tween = create_tween()
	tween.set_loop(3)
	
	tween.tween_property(screen, "modulate:a", 1.0, 0.25)
	tween.tween_property(screen, "modulate:a", 0.0, 0.4)
	
	tween.finished.connect(func():
		screen.visible = false)

func _process(delta: float) -> void:
	if fading:
		fade_timer -= delta
		var alpha = clampf(fade_timer / fade_duration, 0.0, 1.0)
		
		material.albedo_color.a = alpha
		
		if fade_timer <= 0.0:
			net_mesh.visible = false
			area.monitoring = false
			fading = false
	
