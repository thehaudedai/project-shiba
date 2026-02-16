extends Area2D

# ------------------------------------------------------------------------------
# Game Elements
@onready var timer: Timer = $Timer


# Variables + Constants
var SPEED = 400

# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
func _ready() -> void:
	timer.start(randf_range(5, 10))
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
func _process(delta: float) -> void:
	# Movement Mechanics
	var velocity = Vector2(cos(rotation), sin(rotation))
	position.x += SPEED * delta * velocity.x
	position.y += SPEED * delta * velocity.y
	# ------------------------------------------------------------------------------
	
	
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Damages the object;
	# If Character: Deals Damage
func _on_body_entered(body: Node2D) -> void:
	if body.has_method("self_damage"):
		body.self_damage()
		queue_free()
	# ------------------------------------------------------------------------------
	# If Fragment: Destroys Fragment -> body.queue_free()
func _on_area_entered(area: Area2D) -> void:
	if area.has_method("self_destroy"):
		area.self_destroy()
		#area.queue_free()
# ------------------------------------------------------------------------------


func _on_timer_timeout() -> void:
	queue_free()
