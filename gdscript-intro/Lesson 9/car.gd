class_name Car extends Node

@export var year: int = 2007
@export var make: String = "Honda"
@export var model: String = "civic"

var engine_is_on: bool
var _cylinders: int = 4

func _process(delta):
	pass

func set_brake_pedal_pressure(pressure: float):
	var brake_pedal_position: float
	brake_pedal_position = get_brake_pedal_position(pressure)

func get_brake_pedal_position(pressure:float) -> float:
	var brake_pedal_position: float
	return brake_pedal_position
	
