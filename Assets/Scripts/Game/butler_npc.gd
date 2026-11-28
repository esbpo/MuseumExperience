extends Node3D

# Body parts
var left_wheel: Node3D
var right_wheel: Node3D
var screen_label: Label3D

# Constants
const speed: float = 1
var path_points: PackedVector3Array

# Variable parts
var current_point: int = 0
var target_coordinate: Vector3
var wheel_rotation_weight: float = 0
var moving: bool = true
var can_move: bool = true

# External refs
var path: Path3D
var player: CharacterBody3D

# Anger level
var anger: int = 0
var last_collision: ThrowableObject

# Voice line
var current_voice_line: int = 0
var played_voice_line: bool = false
var _interrupted_voiceline: bool = false
var _interrupted_timestamp: float = 0.0

func _ready() -> void:
	left_wheel = $Wheel2
	right_wheel = $Wheel
	screen_label = $Screen/ButlerScreenLabel
	path = $"/root/StartArea/ButlerPath"
	player = $"../Player"
	SetExpression(anger)
	path_points = path.curve.get_baked_points()
	for i in range(len(path_points)):
		path_points[i] += path.global_position
	target_coordinate = path_points[0]
	$VoiceTimer.start(2)

func _process(delta: float) -> void:
	var pos2: Vector2 = Vector2(global_position.x, global_position.z)
	var tar2: Vector2 = Vector2(target_coordinate.x, target_coordinate.z)
	var angle: float = pos2.angle_to_point(tar2)
	
	if pos2.distance_squared_to(tar2) < 0.5 or not moving:
		if moving:
			MoveToPoint("next")
		else:
			tar2 = Vector2(player.global_position.x, player.global_position.z)
			angle = pos2.angle_to_point(tar2)
			rotation.y = -angle + PI/2
			play_voice_line()
	if moving:
		_rotate_wheels(speed * delta)
		var movement: Vector3 = Vector3(tar2.x - pos2.x, 0, tar2.y - pos2.y).normalized()
		movement *= delta * speed
		global_position += movement
		rotation.y = -angle + PI/2
	
	if _interrupted_voiceline and not $%ButlerVoice.playing:
		play_interrupted_voiceline()

func _rotate_wheels(s: float):
	left_wheel.rotate_x(s)
	right_wheel.rotate_x(s)

## Sets the butler's expression to a predefined mode.
##
## Sets the butler's expression to a predefined mode. [br]
## 0 = :| [br]
## 1 = :) [br]
## 2 = :D [br]
## 3 = Follow [br]
## 4 = Hello [br]
## 5 = :( [br]
## 6 = >:( [br]
## 7 = >:O [br]
## 8 = Stop [br]
## 9 = STOP
func SetExpression(e: int) -> void:
	var text: String
	match e:
		0:
			text = ":D"
		1:
			text = ":)"
		2:
			text = ":|"
		3:
			text = ":("
		4:
			text = ">:("
		5:
			text = ">:O"
		6:
			text = "Stop"
		7:
			text = "STOP"
		8:
			text = "Hello"
		9:
			text = "Follow"
	screen_label.text = text

## Moves to a point on the path, depending on the provided flag. [br]
## Accepted flags: "next", "previous", "start", "end"
func MoveToPoint(flag: StringName) -> void:
	var l: int = len(path_points)	
	match flag:
		&"next":
			if current_point + 1 < l:
				current_point += 1
			else:
				current_point = 0
		&"previous":
			if current_point - 1 >= 0:
				current_point -= 1
			else:
				current_point = l
		&"start":
			current_point = 0
		&"end":
			current_point = l - 1
	target_coordinate = path_points[current_point]

## Start the butler moving
func StartMoving() -> void:
	moving = true
	can_move = false
	MoveToPoint("Current")

## Stop the butler moving
func StopMoving() -> void:
	moving = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is ThrowableObject and anger <= 7 and body != last_collision:
		last_collision = body
		if anger <= 6:
			play_hit()
			anger += 1
		SetExpression(anger)
		if anger == 7:
			AttackPlayer()
		
func AttackPlayer() -> void:
	play_hit(4)

func callback() -> void:
	if can_move:
		StartMoving()
		played_voice_line = false
		
func GetInfo() -> Dictionary:
	var dict: Dictionary = {"current_point": current_point, "target_coordinate": target_coordinate, "anger": anger, "current_voice_line": current_voice_line}
	return dict

func SetInfo(dict: Dictionary) -> void:
	current_point = dict["current_point"]
	target_coordinate = dict["target_coordinate"]
	anger = dict["anger"]
	current_voice_line = dict["current_voice_line"]

func play_voice_line() -> void:
	if not played_voice_line:
		$%ButlerVoice.stream = Preload.voice_lines[current_voice_line]
		$%ButlerVoice.play()
		current_voice_line += 1
		played_voice_line = true

func play_hit(_play_index: int = 3) -> void:
	if anger < len(Preload.butler_hit)-2:
		_play_index = clamp(randi_range(anger-1,anger+1),0,len(Preload.butler_hit)-2)
	if $%ButlerVoice.playing:
		_interrupted_voiceline = true
		_interrupted_timestamp = $%ButlerVoice.get_playback_position()
	$%ButlerVoice.stream = Preload.butler_hit[_play_index]
	$%ButlerVoice.play()

func play_interrupted_voiceline() -> void:
	$%ButlerVoice.stream = Preload.voice_lines[current_voice_line-1]
	$%ButlerVoice.play(_interrupted_timestamp-1)
	_interrupted_voiceline = false

func _on_voice_timer_timeout() -> void:
	play_voice_line()
