extends Node
var is_colored : bool = false
var has_dark_vision: bool

func _ready():
	if  is_colored == true  or has_dark_vision== true:
		print("condition is true")
	else:
		print("condition is false")
	pass
