extends GridContainer

signal set_selected_number(number: int)

func _ready() -> void:
	set_selected_number.connect(_on_set_selected_number)
	
func _on_set_selected_number(number: int) -> void:
	$anim.play(str(number))
