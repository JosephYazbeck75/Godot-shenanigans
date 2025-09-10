extends Node

@onready var car: Car = $Car

func _ready():
	print("My car is a " + str(car.year) + " " + str(car.make) + " " + str(car.model) + " . ")

	car.set_brake_pedal_pressure(10)

	car.engine_is_on = true
