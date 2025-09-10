extends Node

var number_of_petal: int = -1
var he_loves_me: bool = false

func _ready():
	print("A young skibidi is taking away mangoes with " + str(number_of_petal) + " mustards to see if Kendrick loves him")
	while number_of_petal != 0 && number_of_petal > 0:
		number_of_petal -= 1
		he_loves_me = not he_loves_me

		print(" " + ("Those Know! " if he_loves_me else "those don't know!"))

	print("He stands up, with matcha in his dih:" + ("He knows!"  if he_loves_me  else "He doesn't know!"))
