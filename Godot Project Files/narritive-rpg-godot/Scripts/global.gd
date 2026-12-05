extends Node

# character names
var father_name: String = "Isko"
var wife_name: String = "Maricela"
var daughter_name: String = "Arlene"
var son_name: String = "Ronny"
var intercom_name: String = "Intercom"
var teddy_bear_name: String = "Luna"

var nickname_revealed: bool = false

var obtain_line: String = "Isko obtained the"

# wife prgress checks
var has_entered_wife_car: bool = false
var has_wedding_ring: bool = false
var has_alcohol_bottle: bool = false
var wife_dialogue_progress: int = 0
var has_divorce_papers: bool = false
var wife_identity_revealed: bool = false

# daughter progress checks
var has_entered_daughter_car: bool = false
var has_teddy_bear: bool = false
var has_worn_story_book: bool = false
var has_woodsworth_figurine: bool = false
var daughter_dialogue_progress: int = 0
var daughter_identity_revealed: bool = false

# son progress checks
var has_entered_son_car: bool = false
var has_messy_music_sheet: bool = false
var has_xylophone: bool = false
var has_school_pamphlet: bool = false
var son_dialogue_progress: int = 0
var son_identity_revealed: bool = false 

#final car checks
var has_entered_final_car: bool = false

# door unlocks
var daughter_car_locked: bool = true # Whether or not the player can open the door at the right end of the wife car and move on to the daughter car
var angel_car_locked: bool = true # Whether the player can unlcoked the door to the first car, where the intercom angel is

# searchs the tree for nodes with the name of the character provided (ie Wife) by the dialogue and calls the reveal_identity function on NPCs
func reveal_charcter(character: String) -> void:
	var game = get_tree().current_scene
	var char = game.find_child(character)
	
func show_memorabilia(memorabilia: String) -> void:
	var ui = get_tree().get_first_node_in_group("dialogue_layer")
	var dialogue = ui.get_child(0)
	dialogue.show_memorabilia(memorabilia)
	
func hide_memorabilia() -> void:
	var ui = get_tree().get_first_node_in_group("dialogue_layer")
	var dialogue = ui.get_child(0)
	dialogue.hide_memorabilia()
	
func fade_in() -> void:
	var ui = get_tree().get_first_node_in_group("dialogue_layer")
	var dialogue = ui.get_child(0)
	dialogue.fade_in()
	
func fade_out() -> void:
	var ui = get_tree().get_first_node_in_group("dialogue_layer")
	var dialogue = ui.get_child(0)
	dialogue.fade_out()
	
const MEMORABILIA = {
	wedding_ring = {
		portrait = preload("res://art/memorabilia_art/RingWife.png"),
		name = "Wedding Ring",
	},
	alcohol_bottle = {
		portrait = preload("res://art/memorabilia_art/AlcoholBottleWife.png"),
		name = "Alcohol Bottle",
	},
	divorce_papers = {
		portrait = preload("res://art/memorabilia_art/DivorcePapersWife.png"),
		name = "Divorce Papers",
	},
	teddy_bear = {
		portrait = preload("res://art/memorabilia_art/TeddyBear.png"),
		name = "Teddy Bear",
	},
	worn_story_book = {
		portrait = preload("res://art/memorabilia_art/Book.png"),
		name = "Worn Story Book",
	},
	woodsworth_figurine = {
		portrait = preload("res://art/memorabilia_art/Figurine.png"),
		name = "Woodsworth Figurine",
	},
	messy_music_sheet = {
		portrait = preload("res://art/memorabilia_art/MessyMusicSheet.png"),
		name = "Messy Music Sheet",
	},
	xylophone = {
		portrait = preload("res://art/memorabilia_art/Xylophone.png"),
		name = "Xylophone",
	},
	school_pamphlet = {
		portrait = preload("res://art/memorabilia_art/SchoolPamphlet.png"),
		name = "School Pamphlet",
	}
}

func timer_func(time):
	await get_tree().create_timer(5.0).timeout
