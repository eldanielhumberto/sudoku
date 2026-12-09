extends Node2D

@onready var board_container: GridContainer = $Controls/Game/Board
@onready var button_numbers: GridContainer = $Controls/Game/ButonNumbers
@export var numbers_count = 4

var board: Array[Array] = []
var board_copy: Array[Array] = []
var selected_number: int

const SPRITE_SIZE = 16
const BOARD_SIZE = 4

func _ready() -> void:
	randomize()
	

	_new_sudoku_game()
	for row in range(BOARD_SIZE):
		for column in range(BOARD_SIZE):
			var idx = column + (row * BOARD_SIZE)
			var button: TextureButton = board_container.get_child(idx)
			button.connect("pressed", _on_set_number_in_cell.bind(row, column))

func _fill_board():
	for row in range(BOARD_SIZE):
		var new_row: Array[int] = []
		for column in range(BOARD_SIZE):
			new_row.append(0)
			
		board.append(new_row)

func _generate_numbers_in_board(row: int, col: int) -> bool:
	var numbers: Array = Array(range(1, BOARD_SIZE + 1))
	numbers.shuffle()
	
	if row == BOARD_SIZE:
		return true

	if col == BOARD_SIZE:
		return _generate_numbers_in_board(row + 1, 0)
	
	if board[row][col] != 0:
		return _generate_numbers_in_board(row, col + 1)
	
	for num in numbers:
		var isValidPosition = _detect_valid_position(row, col, num, board)
		if isValidPosition:
			board[row][col] = num
			var n = _generate_numbers_in_board(row, col + 1)
			if n: return true
			else:
				board[row][col] = 0
	
	return false

func _new_sudoku_game():
	if numbers_count < 0 or numbers_count > (BOARD_SIZE * BOARD_SIZE): 
		print("numbers_count is greater than BOARD_SIZE*BOARD_SIZE or is less than zero")
		return
	
	board = []
	board_copy = []
	selected_number = randi_range(1, BOARD_SIZE)
	button_numbers.emit_signal("set_selected_number", selected_number)
	
	_fill_board()
	_generate_numbers_in_board(0, 0)
	
	var coords: Array[Vector2i] = []
	board_copy = board.duplicate(true)
	for i in range(BOARD_SIZE):
		for j in range(BOARD_SIZE):
			coords.append(Vector2i(i, j))
	
	coords.shuffle()
	for n in range((BOARD_SIZE * BOARD_SIZE) - numbers_count):
		var coord = coords[n]
		board_copy[coord.x][coord.y] = 0
	
	_update_board_gui()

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
			var size = SPRITE_SIZE * (board_copy[row][col] - 1)
			
			if board_copy[row][col] == 0: size = 64
			
			button.texture_normal.region = Rect2i(size, 0, SPRITE_SIZE, SPRITE_SIZE)

func _detect_valid_position(row: int, col: int, value: int, board_n: Array[Array]) -> bool:
	var isValidPosition = true
	
	var quadrant_x: int = (row / 2) * 2
	var quadrant_y: int = (col / 2) * 2
	
	# Detect duplicate number in the same position
	if board_n[row][col] != 0: isValidPosition = false
	
	# Detect duplicate number in the same row
	for y in range(BOARD_SIZE):
		if board_n[row][y] == value:
			isValidPosition = false
			break
	
	# Detect duplicate number in the same column
	for x in range(BOARD_SIZE):
		if board_n[x][col] == value:
			isValidPosition = false
			break
	
	# Detect duplicate number in the same square
	for x in range(quadrant_x, quadrant_x + (BOARD_SIZE / 2)):
		for y in range(quadrant_y, quadrant_y + (BOARD_SIZE / 2)):
			if board_n[x][y] == value:
				isValidPosition = false
				break
				
			if !isValidPosition:
				break;
	
	return isValidPosition

func _on_set_number_in_cell(row: int, col: int) -> void:
	if !_detect_valid_position(row, col, selected_number, board_copy): return
	
	board_copy[row][col] = selected_number
	_update_board_gui()
	
	print("Set {0} in ({1}, {2}) coords".format([selected_number, row, col]))

func _on_number_button_pressed(number: int) -> void:
	selected_number = number
	button_numbers.emit_signal("set_selected_number", number)
