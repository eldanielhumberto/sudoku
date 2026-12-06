extends Control

@onready var board_container: GridContainer = $Board
@export var numbers_count = 4

const BOARD_SIZE = 4
const SPRITE_SIZE = 16

@export var board: Array[Array] = []

func _ready() -> void:
	randomize()
	
	_fill_board()
	_generate_numbers_in_board()
	_print_board()

func _fill_board():
	for row in range(BOARD_SIZE):
		var new_row: Array[TextureButton] = []
		for column in range(BOARD_SIZE):
			var idx = column + (row * BOARD_SIZE)
			new_row.append(board_container.get_child(idx))
		board.append(new_row)

func _generate_numbers_in_board():
	for i in range(numbers_count):
		var isValidPosition = false
		var rand_x = randi_range(0, BOARD_SIZE - 1)
		var rand_y = randi_range(0, BOARD_SIZE - 1)
		var rand_n = randi_range(0, BOARD_SIZE - 1)
		
		var button: TextureButton = board[rand_x][rand_y]
		while !isValidPosition:
			isValidPosition = true
			
			if (button.texture_normal as AtlasTexture).region.position.x != 64:
				isValidPosition = false
			
			if !isValidPosition:
				rand_x = randi_range(0, BOARD_SIZE - 1)
				rand_y = randi_range(0, BOARD_SIZE - 1)
				rand_n = randi_range(0, BOARD_SIZE - 1)
				
				button = board[rand_x][rand_y]

		(button.texture_normal as AtlasTexture).region = Rect2i(SPRITE_SIZE * rand_n, 0, SPRITE_SIZE, SPRITE_SIZE)
		board[rand_x][rand_y] = button
		
func _print_board():
	for row in range(BOARD_SIZE):
		for column in range(BOARD_SIZE):
			print("({0}, {1}): {2}".format([row, column, board[row][column]]))
			#print("({0}, {1}): {2}".format([row, column, (board[row][column].texture_normal as AtlasTexture).region.position.x]))
