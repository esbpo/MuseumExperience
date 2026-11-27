extends CharacterBody3D

@onready var player_camera_pivot: Node3D = $PlayerCameraPivot
@onready var player_camera: Camera3D = $PlayerCameraPivot/PlayerCamera
@onready var interact_ray: RayCast3D = $PlayerCameraPivot/PlayerCamera/InteractRay
@onready var interact_label: Label = $CanvasLayer/InteractLabel

@export var speed: float
var jump_speed: float = WALK_SPEED
var direction: Vector3
var gravity: float = 9.8
var collider: Area3D
const STAND_HEIGHT: float = 1.80
const WALK_SPEED: float = 2.0
const SENSITIViTY: float = 0.003
const JUMP_VELOCITY: float = 4.5

@onready var Inventory = $InventoryCanvasLayer/Inventory

var max_look_angle: float = 90

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	process_mode = Node.PROCESS_MODE_PAUSABLE
	if get_tree().current_scene.name != "StartArea":
		Inventory.hide()
	
func _process(_delta: float) -> void:
	if interact_ray.is_colliding():
		collider = interact_ray.get_collider()
		if collider is PlayerInteractables:
			interact_label.visible = true
		else:
			interact_label.visible = false
	else:
		interact_label.visible = false
	if Input.is_action_just_pressed("Interact"):
		if interact_ray.is_colliding() and collider is PlayerInteractables:
			collider.PlayerInteract()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
		
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_speed = speed
	
	# Handle throw
	if Input.is_action_just_pressed("Throw"):
		var item: ThrowableObject = Inventory.get_slot().throwable_object
		if item:
			var throwable_object: ThrowableObject = ThrowableObject.new()
			throwable_object.set_global_transform($PlayerCameraPivot/PlayerCamera/ThrowMarker.global_transform)
			get_parent().add_child(throwable_object)
			var sceneflag = true if item.object_name == "black_bull" else false
			throwable_object.create(item.object_name, 1, sceneflag)
			
			Inventory.throw()
		
			#Calculate velocity with flat angles
			var marker = $PlayerCameraPivot/PlayerCamera/ThrowMarker
			var player_pos = Vector2(global_position.x,global_position.z)
			var marker_pos = Vector2(marker.global_position.x,marker.global_position.z)
			var flat_angle = player_pos.angle_to_point(marker_pos)
			var throw_velocity = Vector3(
				cos(flat_angle) * cos(marker.global_rotation.x),
				marker.global_rotation.x,
				sin(flat_angle) * cos(marker.global_rotation.x)
			).normalized() * 10
			throwable_object.linear_velocity = throw_velocity
	
	var input_dir = Input.get_vector("Left", "Right", "Forward", "Backward")
	direction = (player_camera_pivot.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		if is_on_floor():
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = direction.x * jump_speed
			velocity.z = direction.z * jump_speed
	elif is_on_floor():
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 8.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 8.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * jump_speed, delta * 5.0)
		velocity.z = lerp(velocity.z, direction.z * jump_speed, delta * 5.0)
	
	move_and_slide()

func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		player_camera_pivot.rotate_y(-event.relative.x * SENSITIViTY)
		player_camera.rotate_x(-event.relative.y * SENSITIViTY)
		player_camera.rotation.x = clamp(player_camera.rotation.x, deg_to_rad(-max_look_angle), deg_to_rad(max_look_angle))

func Die(item: String, for_real_for_real: bool = false):
	if not for_real_for_real:
		ScoreKeeper.ReturnToMain(item)
