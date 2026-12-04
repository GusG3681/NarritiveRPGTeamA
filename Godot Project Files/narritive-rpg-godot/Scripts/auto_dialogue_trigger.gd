extends Area2D

var enter_wife_car: DialogueResource = preload("res://dialogue/conversations/enter_wife_car.dialogue")
var enter_daughter_car: DialogueResource = preload("res://dialogue/conversations/daughter_car_intro.dialogue")
var enter_son_car: DialogueResource = preload("res://dialogue/conversations/enter_son_car.dialogue")
var enter_final_car: DialogueResource = preload("res://dialogue/conversations/final_interaction.dialogue")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update_car() -> void:
	if str(get_node("..")).begins_with("car_starter"):
		pass
	elif str(get_node("..")).begins_with("car1"):
		if Global.has_entered_wife_car == false:
			Global.has_entered_wife_car = true
			get_tree().current_scene.call_dialogue(enter_wife_car)
	elif str(get_node("..")).begins_with("car2"):
		if Global.has_entered_daughter_car == false:
			Global.has_entered_daughter_car = true
			get_tree().current_scene.call_dialogue(enter_daughter_car)
	elif str(get_node("..")).begins_with("car3"):
		if Global.has_entered_son_car == false:
			Global.has_entered_son_car = true
			get_tree().current_scene.call_dialogue(enter_son_car)
	elif str(get_node("..")).begins_with("front_car"):
		pass
	elif str(get_node("..")).begins_with("backcar"):
		get_tree().current_scene.call_dialogue(enter_final_car)
		if not Global.has_entered_final_car:
			Global.has_entered_final_car = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		_update_car()
		
