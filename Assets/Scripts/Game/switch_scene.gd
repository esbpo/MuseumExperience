extends Node3D
# IMPORTANT
# Do NOT make packed_scene a default value in this scene. Instead, change it in the instanced scene under start_area
@export var packed_scene: PackedScene 
@export var image: CompressedTexture2D

func _ready() -> void:
	$ExhibitionScreen/IdleScreenSprite.texture = image

func SwitchScene():
	if not $"../ButlerNpc".moving:
		ScoreKeeper.UpdatePos()
		get_tree().change_scene_to_packed(packed_scene)
