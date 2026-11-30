extends Node2D

signal inventory_changed

@export var max_items: int = 12

# Array to hold the items picked up in the inventory
var inventory: Array[Dictionary] = [];

func add_item(item_name: String) -> bool:
	if inventory.size() >= max_items:
		print("Full inventory, couldn't pick up: ", item_name)
		return false
	print(Global.MEMORABILIA[item_name].name)
	var item_data = {
		"name": Global.MEMORABILIA[item_name].name,
		"icon": Global.MEMORABILIA[item_name].portrait
	}
	
	inventory.append(item_data)
	print("Picked up an item: ", item_data.name)
	print("Current inventory: ", inventory.map(func(item): return item.name))
	inventory_changed.emit()
	return true
		
func pop_item(item_name: String) -> Dictionary:
		for i in range(inventory.size()):
			if inventory[i].get("name") == item_name:
				var removed_item = inventory.pop_at(i)
				print("Removed item: ", item_name)
				print("Current inventory: ", inventory.map(func(item): return item.name))
				inventory_changed.emit()
				return removed_item
		return {}
		
func has_item(item_name: String) -> bool:
		for item in inventory:
			if item.get("name") == item_name:
				return true
		return false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
