class_name InventorySlot
extends MarginContainer

var throwable_object

var InventoryBackground: TextureRect
var InventoryItem: TextureRect
var InventoryCursor: ColorRect
var cursor_color: Color = Color(100, 100, 100, 0.2)

func create() -> void:
	throwable_object = null
	
	InventoryBackground = TextureRect.new()
	InventoryBackground.texture = preload("res://Assets/Resources/Textures/hotbar_slot.png")
	add_child(InventoryBackground)
	
	InventoryItem = TextureRect.new()
	add_child(InventoryItem)
	
	InventoryCursor = ColorRect.new()
	InventoryCursor.color = cursor_color
	add_child(InventoryCursor)
	InventoryCursor.hide()

func add_item(object: ThrowableObject) -> bool:
	if !throwable_object:
		InventoryItem.texture = object.icon
		throwable_object = object
		return true
	return false

func remove_item() -> void:
	InventoryItem.texture = null
	throwable_object = null

func show_cursor() -> void:
	InventoryCursor.show()

func hide_cursor() -> void:
	InventoryCursor.hide()

func get_object_name():
	return throwable_object.object_name if throwable_object else null
