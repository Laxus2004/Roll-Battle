extends Node2D

# Declare references for nodes at the top
var health1_ref
var health2_ref
var roll1_ref
var roll2_ref
var high_ref

# Declare class variables and initialize them here
var turn = 0
# Initialize high_coords with the correct values
var high_coords = [0, 8, 622, 12]
var health1 = 20
var health2 = 20
var rng = RandomNumberGenerator.new()

func _ready():
	# Connect references to nodes in the scene tree
	health1_ref = find_child("Health1")
	health2_ref = find_child("Health2")
	roll1_ref = find_child("Roll1")
	roll2_ref = find_child("Roll2")
	high_ref = find_child("Highlight")

	# Start a new game when the scene is ready
	new_game()

func _on_attack_pressed() -> void:
	# Call the attack function to perform the battle logic
	attack()

func _on_new_game_pressed() -> void:
	# Call the new_game function to reset the game
	new_game()

func new_game():
	# Reset health values and UI
	health1 = 20
	health2 = 20
	health1_ref.text = "Health: 20"
	health2_ref.text = "Health: 20"

	# Reset roll labels
	roll1_ref.text = "Roll: 0"
	roll2_ref.text = "Roll: 0"

	# Reset highlight to player 1's position
	turn = 0
	high_ref.position.x = high_coords[0]
	high_ref.position.y = high_coords[1]

func attack():
	# Generate a random number between 1 and 6 for the roll
	var roll = rng.randi_range(1, 6)

	# Check which player's turn it is
	if turn == 0:
		# Player 1 attacks Player 2
		roll1_ref.text = "Roll: " + str(roll)
		health2 -= roll
		if health2 <= 0:
			health2 = 0
			health2_ref.text = "Lost!"
		else:
			health2_ref.text = "Health: " + str(health2)

	else:
		# Player 2 attacks Player 1
		roll2_ref.text = "Roll: " + str(roll)
		health1 -= roll
		if health1 <= 0:
			health1 = 0
			health1_ref.text = "Lost!"
		else:
			health1_ref.text = "Health: " + str(health1)

	# Toggle turn and move highlight box for the next turn
	turn = 1 - turn
	high_ref.position.x = high_coords[2 * turn]
	high_ref.position.y = high_coords[2 * turn + 1]
