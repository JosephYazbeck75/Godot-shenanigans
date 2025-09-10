extends Node

var main_street: Array[int]

func _ready():
	main_street.resize(6) # 0,1,2,3,4,5
	main_street[0] = 5
	main_street[1] = 2
	main_street[2] = 0
	main_street[3] = -1
	main_street[4] = -2
	main_street[5] = -3
	
	var total_occupants: int
	var occupied_houses: int
	var average_occupants: float
	
	for house in main_street:
		if house > 0:
			total_occupants += house
			occupied_houses += 1
		
	average_occupants = total_occupants / float(occupied_houses)
	print("the total amount of occupied houses is: " + str(occupied_houses))
	print("the average occupants of: " + str(average_occupants))
		
