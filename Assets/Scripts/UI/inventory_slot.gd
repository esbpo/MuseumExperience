class_name InventorySlot
extends MarginContainer

var throwable_object

var InventoryBackground: TextureRect
var InventoryItem: TextureRect
var InventoryCursor: ColorRect
var cursor_color: Color = Color(130, 130, 130, 0.2)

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
	if throwable_object == null:
		InventoryItem.texture = object.icon
		throwable_object = object
		return true
	return false

func remove_item() -> bool:
	if throwable_object != null:
		InventoryItem.texture = null
		throwable_object = null
		return true
	return false

func show_cursor() -> void:
	InventoryCursor.show()

func hide_cursor() -> void:
	InventoryCursor.hide()
