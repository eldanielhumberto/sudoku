extends Node2D

@onready var board_container: GridContainer = $Controls/Game/Board
@export var numbers_count = 4
var board: Array[Array] = []

const CELL_EMPTY_X_POSITION = 64
const SPRITE_SIZE = 16
const BOARD_SIZE = 4

func _ready() -> void:
	randomize()
	
	_fill_board()
	_generate_numbers_in_board()
	# _print_board()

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
			
			var quadrant_x: int = (rand_x / 2) * 2
			var quadrant_y: int = (rand_y / 2) * 2
			
			# Detect duplicate number in the same position
			if button.texture_normal.region.position.x != CELL_EMPTY_X_POSITION:
				isValidPosition = false
			
			# Detect duplicate number in the same row
			for col in range(BOARD_SIZE):
				if board[rand_x][col].texture_normal.region.position.x == SPRITE_SIZE * rand_n:
					isValidPosition = false
					break
			
			# Detect duplicate number in the same column
			for row in range(BOARD_SIZE):
				if board[row][rand_y].texture_normal.region.position.x == SPRITE_SIZE * rand_n:
					isValidPosition = false
					break
			
			# Detect duplicate number in the same square
			for row in range(quadrant_x, quadrant_x + (BOARD_SIZE / 2)):
				for col in range(quadrant_y, quadrant_y + (BOARD_SIZE / 2)):
					if board[row][col].texture_normal.region.position.x == SPRITE_SIZE * rand_n:
						isValidPosition = false
						break
				
				if !isValidPosition:
					break;
			
			# Set new position
			if !isValidPosition:
				rand_x = randi_range(0, BOARD_SIZE - 1)
				rand_y = randi_range(0, BOARD_SIZE - 1)
				rand_n = randi_range(0, BOARD_SIZE - 1)
				
				button = board[rand_x][rand_y]

		button.texture_normal.region = Rect2i(SPRITE_SIZE * rand_n, 0, SPRITE_SIZE, SPRITE_SIZE)
	

func _print_board():
	for row in range(BOARD_SIZE):
		for column in range(BOARD_SIZE):
			print("({0}, {1}): {2}".format([row, column, board[row][column]]))
			#print("({0}, {1}): {2}".format([row, column, (board[row][column].texture_normal as AtlasTexture).region.position.x]))
