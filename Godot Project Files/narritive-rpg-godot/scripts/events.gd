extends Node

#literally just holds all custom signals
#when the player exits the bad ending
signal bad_ending
# when the player exits the good ending
signal good_ending
# when the player just wants to return to the menu
signal exit_request
# when the player just wants to open settings
signal settings_request

# when the end of the wife interaction happens 
# (collecting the last piece of memorbillia)
signal finished_wife_car

#end of daughter car
signal finished_daughter_car

#end of son car
signal finished_son_car


func player_walks_off():
	get_tree().current_scene.get_first_node_in_group('player').walk_off_right()
