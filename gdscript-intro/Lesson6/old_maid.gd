extends Node

var deck: Array[int]
var hands: Array

func _ready():
	init_deck()
	init_hands()
	deal()

	for cards in hands:
		print(cards)

	print(deck)
func init_deck():
	for rank in range(1,14):
		for suit in 4:
			deck.append(rank)
			if rank == 12:
				break
	deck.shuffle()
func init_hands():
	for hand in 4:
		hands.append([])

func deal():
	var hand: int = 1
	
	for cards in deck.size():
		hands[hand].push_back(deck.pop_back())
		hand += 1
		hand %= hands.size()
func remove_pairs(hand: Array):
	var found_pair: bool = true
	for card1 in hand.size()-1:
		for card2 in range(card1 + 1, hand.size()):
			if (card1 == card2):
				found_pair = true
				hand.remove_at(card2)
				hand.remove_at(card1)
				break
		
