extends Node2D

@onready var board_container: GridContainer = $Controls/Game/Board
@export var numbers_count = 4

var board: Array[Array] = []
var selected_number: int

const CELL_EMPTY_X_POSITION = 64
const SPRITE_SIZE = 16
const BOARD_SIZE = 4

func _ready() -> void:
	randomize()
	
	_fill_board()
	_generate_numbers_in_board()
	_update_board_gui()

func _fill_board():
	for row in range(BOARD_SIZE):
		var new_row: Array[int] = []
		for column in range(BOARD_SIZE):
			var idx = column + (row * BOARD_SIZE)
			var button: TextureButton = board_container.get_child(idx)
			
			new_row.append(0)
			button.connect("pressed", _on_set_number_in_cell.bind(row, column, idx))
		board.append(new_row)

func _generate_numbers_in_board():
	for i in range(numbers_count):
		var isValidPosition = false
		
		var rand_x = randi_range(0, BOARD_SIZE - 1)
		var rand_y = randi_range(0, BOARD_SIZE - 1)
		var rand_n = randi_range(0, BOARD_SIZE)
		
		while !isValidPosition:
			isValidPosition = _detect_valid_position(rand_x, rand_y, rand_n)
			
			# Set new position
			if !isValidPosition:
				rand_x = randi_range(0, BOARD_SIZE - 1)
				rand_y = randi_range(0, BOARD_SIZE - 1)
				rand_n = randi_range(0, BOARD_SIZE)

		board[rand_x][rand_y] = rand_n	

func _print_board():
	for row in range(BOARD_SIZE):
		for column in range(BOARD_SIZE):
			print("({0}, {1}): {2}".format([row, column, board[row][column]]))
			#print("({0}, {1}): {2}".format([row, column, (board[row][column].texture_normal as AtlasTexture).region.position.x]))

func _update_board_gui():
	for row in range(BOARD_SIZE):
		for col in range(BOARD_SIZE):
			var idx = col + (row * BOARD_SIZE)
			var button: TextureButton = board_container.get_child(idx)
			var size = SPRITE_SIZE * (board[row][col] - 1)
			
			if board[row][col] == 0: size = 64
			
			button.texture_normal.region = Rect2i(size, 0, SPRITE_SIZE, SPRITE_SIZE)

func _detect_valid_position(row: int, col: int, value) -> bool:
	var isValidPosition = true
	
	var quadrant_x: int = (row / 2) * 2
	var quadrant_y: int = (col / 2) * 2
	
	# Detect duplicate number in the same position
	if board[row][col] != 0: isValidPosition = false
	
	# Detect duplicate number in the same row
	for y in range(BOARD_SIZE):
		if board[row][y] == value:
			isValidPosition = false
			break
	
	# Detect duplicate number in the same column
	for x in range(BOARD_SIZE):
		if board[x][col] == value:
			isValidPosition = false
			break
	
	# Detect duplicate number in the same square
	for x in range(quadrant_x, quadrant_x + (BOARD_SIZE / 2)):
		for y in range(quadrant_y, quadrant_y + (BOARD_SIZE / 2)):
			if board[x][y] == value:
				isValidPosition = false
				break
				
			if !isValidPosition:
				break;
	
	return isValidPosition

func _on_set_number_in_cell(row: int, col: int, idx: int) -> void:
	if !_detect_valid_position(row, col, selected_number): return
	
	board[row][col] = selected_number
	_update_board_gui()
	
	print("Set {0} in ({1}, {2}) coords".format([selected_number, row, col]))

func _on_number_button_pressed(number: int) -> void:
	selected_number = number
	$"Controls/Game/ButonNumbers".emit_signal("set_selected_number", number)
