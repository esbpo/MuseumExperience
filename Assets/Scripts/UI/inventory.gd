#? class_name Inventory
extends Control

var inventory_size: int
var inventory: Array = [] #[ThrowableObject]
var inventory_slots: Array = [InventorySlot]
var current_slot: int = 0

var can


var label: Label

func _ready() -> void:
	create(5)
	can = ThrowableObject.new()
	can.create("can")

# Test inputs
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Forward"):
		move_inventory_slot(1)
	if Input.is_action_just_pressed("Backward"):
		move_inventory_slot(-1)
	if Input.is_action_just_pressed("Jump"):
		add_to_inventory(can)
	if Input.is_action_just_pressed("throw"):
		throw()


func create(inv_size: int) -> void:
	for i in range(inv_size):
		#inventory.append(0)
		
		var hotbar_slot: InventorySlot = InventorySlot.new()
		hotbar_slot.create()
		inventory_slots.append(hotbar_slot)
		$InventoryRow.add_child(hotbar_slot)
	inventory_size = len(inventory)
	label = $"%Label"
	#update_inventory_display(false)


func update_inventory_display(move_slot_cursor: bool) -> void:
	label.text = str(inventory)
	label.show()
	if move_slot_cursor:
		print(current_slot)
		pass


func move_inventory_slot(amount: int) -> void:
	inventory_slots[current_slot].hide_cursor()
	if amount < 0: #(a-b) % m = ((a-b) % m + m) % m
		current_slot = ((current_slot + amount) % inventory_size + inventory_size) % inventory_size
	else:
		current_slot = (current_slot + amount) % inventory_size
	inventory_slots[current_slot].show_cursor()
	#update_inventory_display(true)


func add_to_inventory(object: ThrowableObject) -> void:
	inventory_slots[current_slot].add_item(object)
	#update_inventory_display(false)


func throw() -> bool:
	return inventory_slots[current_slot].remove_item()
	#if inventory[current_slot] != 0:
	#	inventory[current_slot] = 0
	##	update_inventory_display(false)
	#	return true
	#return false


func remove_from_inventory(slot: int) -> void: # Remove from specific slot
	if slot < inventory_size - 1:
		inventory[slot] = 0
		#update_inventory_display(false)
