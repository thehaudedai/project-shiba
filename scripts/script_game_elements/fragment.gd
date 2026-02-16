extends Node2D


@onready var timer: Timer = $Timer


const fragment_list = {
	"Health": "res://scenes/game_elements/sub-fragments/health.tscn"
}

const fragment_timer = {
#	"Fragment" : Timer Time in Seconds
	"Health": 5
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var keys = fragment_list.keys()
	var choice = keys[randi_range(0, keys.size() - 1)]
	var path = fragment_list[choice]
	var time = fragment_timer[choice]
	
	add_child(get_fragment(path))
	timer.start(time)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func get_fragment(fragment_path: String):
	var fragment_scene = load(fragment_path)
	var fragment = fragment_scene.instantiate()
	
	return fragment

func self_destroy():
	queue_free()
	


func _on_timer_timeout() -> void:
	queue_free()
