extends Node

var player_transform: Transform3D
var player_camera_pivot_rot: Vector3
var player_camera_rot: Vector3
var butler_transform: Transform3D
var butler_info: Dictionary
var player_inventory: Array

## Do not call from not start_area.tscn, will cause unexpected behavior
func UpdatePos():
	if get_tree().current_scene == $"/root/StartArea":
		player_transform = $"/root/StartArea/Player".global_transform
		player_camera_pivot_rot = $"/root/StartArea/Player/PlayerCameraPivot".rotation
		player_camera_rot = $"/root/StartArea/Player/PlayerCameraPivot/PlayerCamera".rotation
		butler_transform = $"/root/StartArea/ButlerNpc".global_transform
		butler_info = $"/root/StartArea/ButlerNpc".GetInfo()
		
		for i in $"/root/StartArea/Player/InventoryCanvasLayer/Inventory".inventory:
			player_inventory.append(i.get_object_name())

func ReturnToMain(item: String):
	get_tree().change_scene_to_file("res://Assets/Scenes/Game/start_area.tscn")
	await get_tree().node_added
	$"/root/StartArea/Player".global_transform = player_transform
	$"/root/StartArea/ButlerNpc".global_transform = butler_transform
	$"/root/StartArea/Player/PlayerCameraPivot".rotation = player_camera_pivot_rot
	$"/root/StartArea/Player/PlayerCameraPivot/PlayerCamera".rotation = player_camera_rot
	$"/root/StartArea/ButlerNpc".SetInfo(butler_info)
	
	$"/root/StartArea/Player/InventoryCanvasLayer/Inventory".initialize()
	var n: int = 0
	for i in player_inventory:
		if i:
			$"/root/StartArea/Player/InventoryCanvasLayer/Inventory".add_to_specific_slot(i, n)
		n += 1
	$"/root/StartArea/Player/InventoryCanvasLayer/Inventory".add_to_inventory(item)
	player_inventory = []
