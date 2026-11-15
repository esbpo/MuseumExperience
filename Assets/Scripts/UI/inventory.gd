#? class_name Inventory
extends Control

var inventory_size: int
var inventory: Array = []
var current_slot: int = 0


func create(size: int) -> void:
	for i in range(size):
		inventory.append(0)
	inventory_size = len(inventory)


func move_inventory_slot(amount: int) -> void:
	current_slot = (current_slot + amount) % (inventory_size + 1)


func add_to_inventory(object: ThrowableObject) -> void:
	inventory[current_slot] = object


func throw() -> bool:
	if inventory[current_slot] != 0:
		inventory[current_slot] = 0
		return true
	return false


func remove_from_inventory(slot: int) -> void: # Remove from specific slot
	if slot < inventory_size - 1:
		inventory[slot] = 0
