extends Node2D

var is_drag = false
var image_scene
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	# preload the scene
	image_scene = load("res://gambar.tscn")
	
	# Instantiate drag creation state
	is_drag = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if is_drag == true:
		is_drag = false
		$drag_timer.start()

func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventScreenDrag and is_drag:
		# create a new topping at mouse position
		var new_topping = image_scene.instantiate()
		$Sprite2D/Area2D/nodes.add_child(new_topping)
		
		# Apply random rotation and position
		new_topping.rotation = rng.randf_range(-10,10)
		new_topping.global_position = get_global_mouse_position()

		# Prevent immediate re-create  of topping
		is_drag = false
		$drag_timer.start()

func _on_drag_timer_timeout():
	is_drag = true

func _exit_tree():
	# Clean up resources
	image_scene = null
