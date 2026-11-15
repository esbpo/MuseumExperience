#? class_name Inventory
extends Control

var inventory_size: int
var inventory: Array = [] #[ThrowableObject]
var current_slot: int = 0

var label: Label

func _ready() -> void:
	create(5)

# Test inputs
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Forward"):
		move_inventory_slot(1)
	if Input.is_action_just_pressed("Backward"):
		move_inventory_slot(-1)
	if Input.is_action_just_pressed("Jump"):
		add_to_inventory(5)
	if Input.is_action_just_pressed("throw"):
		print(throw())


func create(inv_size: int) -> void:
	for i in range(inv_size):
		inventory.append(0)
	inventory_size = len(inventory)
	label = $"%Label"
	update_inventory_display(false)


func update_inventory_display(move_slot_cursor: bool) -> void:
	label.text = str(inventory)
	label.show()
	if move_slot_cursor:
		#move_slot_cursor()
		print(current_slot)
		pass


func move_inventory_slot(amount: int) -> void:
	if amount < 0: #(a-b) % m = ((a-b) % m + m) % m
		current_slot = ((current_slot + amount) % inventory_size + inventory_size) % inventory_size
	else:
		current_slot = (current_slot + amount) % inventory_size
	update_inventory_display(true)


func add_to_inventory(object: int) -> void:
	inventory[current_slot] = object
	update_inventory_display(false)


func throw() -> bool:
	if inventory[current_slot] != 0:
		inventory[current_slot] = 0
		update_inventory_display(false)
		return true
	return false


func remove_from_inventory(slot: int) -> void: # Remove from specific slot
	if slot < inventory_size - 1:
		inventory[slot] = 0
		update_inventory_display(false)
