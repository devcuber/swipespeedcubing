extends Node

# Global Variables
var booster_count = 0
var coin_count = 0
var day_count = 1 # Start at day 1

# Example Functions (You can add more as needed)
func add_boosters(amount):
	booster_count += amount
	print("Boosters: ", booster_count)

func add_coins(amount):
	coin_count += amount
	print("Coins: ", coin_count)

func next_day():
	day_count += 1
	print("Day: ", day_count)

func save_game():
	# Your save game logic here
	print("Game saved!")

func load_game():
	# Your load game logic here
	print("Game loaded!")
