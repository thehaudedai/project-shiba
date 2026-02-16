extends Camera2D

@onready var blue_orb: CharacterBody2D = %BlueOrb
@onready var green_orb: CharacterBody2D = %GreenOrb

var prev_position: Vector2

func _ready() -> void:
	position = calculate_midpoint()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position = calculate_midpoint()
	prev_position = position

func calculate_midpoint():
	if blue_orb and green_orb:
		var midpoint_x = (blue_orb.position.x + green_orb.position.x) / 2
		var midpoint_y = (blue_orb.position.y + green_orb.position.y) / 2
	
		var midpoint = Vector2(midpoint_x, midpoint_y)
	
		return midpoint
	else:
		return prev_position
