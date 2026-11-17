#? class_name Inventory
extends Control

var inventory_size: int
var inventory: Array[InventorySlot] = []
var current_slot: int = 0

const OBJECTS: Array = ["can", "defibrillator", "flatscreen", "hose", "gas_mask", "black_bull"]
var objectcycle: int = 0

var label: Label

func _ready() -> void:
	create(7)

# Test inputs
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("InventoryUp"):
		move_inventory_slot(1)
	if Input.is_action_just_pressed("InventoryDown"):
		move_inventory_slot(-1)
	if Input.is_action_just_pressed("_add_to_slot"):
		var object = ThrowableObject.new()
		object.create(OBJECTS[objectcycle])
		add_to_slot(object)
	if Input.is_action_just_pressed("_add"):
		var object = ThrowableObject.new()
		object.create(OBJECTS[objectcycle])
		add_to_inventory(object)
	if Input.is_action_just_pressed("_itemup"):
		objectcycle = (objectcycle + 1) % len(OBJECTS)
	if Input.is_action_just_pressed("_itemdown"):
		objectcycle = ((objectcycle - 1) % len(OBJECTS) + len(OBJECTS)) % len(OBJECTS)


func create(inv_size: int) -> void:
	for i in range(inv_size):
		var hotbar_slot: InventorySlot = InventorySlot.new()
		hotbar_slot.create()
		inventory.append(hotbar_slot)
		$InventoryRow.add_child(hotbar_slot)
	inventory_size = len(inventory)
	inventory[current_slot].show_cursor()


func move_inventory_slot(amount: int) -> void:
	inventory[current_slot].hide_cursor()
	if amount < 0: #(a-b) % m = ((a-b) % m + m) % m
		current_slot = ((current_slot + amount) % inventory_size + inventory_size) % inventory_size
	else:
		current_slot = (current_slot + amount) % inventory_size
	inventory[current_slot].show_cursor()


func add_to_slot(object: ThrowableObject) -> void:
	inventory[current_slot].add_item(object)


func throw() -> void:
	inventory[current_slot].remove_item()


func remove_from_inventory(slot: int) -> void: # Remove from specific slot
	if slot < inventory_size - 1:
		inventory[slot] = null


func get_slot() -> InventorySlot:
	return inventory[current_slot]


func add_to_inventory(object: ThrowableObject) -> void:
	for slot in inventory:
		if slot.add_item(object):
			return
