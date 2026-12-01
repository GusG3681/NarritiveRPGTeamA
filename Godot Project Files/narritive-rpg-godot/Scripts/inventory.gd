extends Node2D

signal inventory_changed

@export var max_items: int = 12

# Array to hold the items picked up in the inventory
var inventory: Array[Dictionary] = [];

func add_item(item_data: Dictionary) -> bool:
	if has_item(item_data.get("name", "")):
		print("Already have item: ", item_data.get("name"))
		return false
    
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
	
func add_memorabilia(item_name: String, icon_path: String) -> void:
	var item_data = {
		"name": item_name,
		"icon": load(icon_path),
		"used": false
	}

	add_item(item_data)
		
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
		

func mark_item_used(item_name: String) -> void:
	print("Trying to mark as used: ", item_name)
	print("Current inventory: ", inventory)
	for item in inventory:
		print("Checking item: ", item.get("name"))

		if item.get("name") == item_name:
			item["used"] = true
			print("SUCCESS: Marked ", item_name, " as used!")
			inventory_changed.emit()
			return
	print("FAILED: Item not found: ", item_name)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
