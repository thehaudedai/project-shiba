extends Node2D

# ------------------------------------------------------------------------------
# Game Elements
@onready var blue_orb: CharacterBody2D = %BlueOrb
@onready var green_orb: CharacterBody2D = %GreenOrb

@onready var pulse_timer: Timer = $Timers/PulseTimer
@onready var fragment_timer: Timer = $Timers/FragmentTimer
@onready var boundary_timer: Timer = $Timers/BoundaryTimer

@onready var camera_node: Camera2D = $Camera


# Variables + Constants

var camera_edges

var pulse_timer_range = 1
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func _ready() -> void:
	camera_edges = update_bounds()
	Engine.time_scale = 1
	add_child(get_death_menu())
	pulse_timer.start(randf_range(1, pulse_timer_range+1))
	fragment_timer.start(randf_range(5, 10))
# ------------------------------------------------------------------------------

	
# ------------------------------------------------------------------------------
func _process(_delta: float) -> void:
	camera_edges = update_bounds()
	within_bound(green_orb)
	within_bound(blue_orb)
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func update_bounds():
	var camera_center = camera_node.global_position
	var world_width = (get_viewport().get_visible_rect().size * camera_node.zoom)
	var half = world_width / 2	

	return {
		"LEFT": camera_center.x - half.x,
		"RIGHT": camera_center.x + half.x,
		"TOP": camera_center.y - half.y,
		"BOTTOM": camera_center.y + half.y
	}

# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func spawn_pulse():
	# Loading the Erasure Pulse
	const erasure_pulse_scene = preload("res://scenes/game_elements/erasure_pulse.tscn")
	var erasure_pulse = erasure_pulse_scene.instantiate()
	
	# Spawn Point:
	# | 1: Top    | 2: Left    | 3: Bottom    | 4: Right    |
	var spawn_from = randi_range(1, 4)
	var spawnx
	var spawny
	var offset = 80
	
	if spawn_from == 1:
		spawnx = randi_range(camera_edges.LEFT, camera_edges.RIGHT)
		spawny = camera_edges.TOP - offset
	elif spawn_from == 2:
		spawny = randi_range(camera_edges.TOP, camera_edges.BOTTOM)
		spawnx = camera_edges.LEFT - offset
	elif spawn_from == 3:
		spawnx = randi_range(camera_edges.LEFT, camera_edges.RIGHT)
		spawny = camera_edges.BOTTOM + offset
	elif spawn_from == 4:
		spawny = randi_range(camera_edges.TOP, camera_edges.BOTTOM)
		spawnx = camera_edges.RIGHT + offset
	
	# Target Point:
	var targetx = randf_range(camera_edges.LEFT, camera_edges.RIGHT)
	var targety = randf_range(camera_edges.TOP, camera_edges.BOTTOM)

	
	# Getting angle:
	# Using Slope Formula: -> Int Value
	var delta_y = targety - spawny
	var delta_x = targetx - spawnx
	
	# Tan int Value: -> Angle
	var angle_radian = atan2(delta_y, delta_x)
	var angle_degree = (180 * angle_radian) / PI
	# Angle -> Rotation
	erasure_pulse.rotation_degrees = angle_degree
	
	
	erasure_pulse.position = Vector2(spawnx, spawny)
	return erasure_pulse
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func spawn_fragment():
	const fragment_scene = preload("res://scenes/game_elements/fragment.tscn")
	var fragment = fragment_scene.instantiate()
	
	var spawn_x = randi_range(camera_edges.LEFT, camera_edges.RIGHT)
	var spawn_y = randi_range(camera_edges.TOP, camera_edges.BOTTOM)
	
	fragment.position = Vector2(spawn_x, spawn_y)
	
	return fragment
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func get_death_menu():
	const death_menu_scene = preload("res://scenes/ui_and_resusable/death_menu.tscn")
	var death_menu = death_menu_scene.instantiate()
	death_menu.setup_orbs(blue_orb, green_orb)
	var center_x = (camera_edges.LEFT + camera_edges.RIGHT) / 2
	var center_y = (camera_edges.TOP + camera_edges.BOTTOM) / 2
	death_menu.position = Vector2(center_x, center_y)
	return death_menu
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func _on_pulse_timer_timeout() -> void:
	add_child(spawn_pulse())
	pulse_timer.start(randf_range(0, pulse_timer_range))
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func _on_fragment_timer_timeout() -> void:
	add_child(spawn_fragment())
	fragment_timer.start(randf_range(5, 10))
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func within_bound(character):
	if not character:
		return
	if character.position.x > camera_edges.RIGHT or character.position.x < camera_edges.LEFT or character.position.y > camera_edges.BOTTOM or character.position.y < camera_edges.TOP:
		if boundary_timer.is_stopped():
			boundary_timer.start(1)
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------
func _on_boundary_timer_timeout() -> void:
	blue_orb.self_damage()
	green_orb.self_damage()
# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------


# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
