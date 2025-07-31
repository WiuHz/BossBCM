extends CharacterBody2D

@export var speed = 100.0
var nearby_items: Array[Area2D] = []
var my_items: Array[Area2D] = []

func _movement(delta):
	var direct = Vector2.ZERO
	
	if Input.is_action_pressed("ui_up"):
		direct.y += 1 
	if Input.is_action_pressed("ui_down"):
		direct.y -= 1
	if Input.is_action_pressed("ui_left"):
		direct.x -= 1
	if Input.is_action_pressed("ui_right"):
		direct.x += 1 
		
	velocity = direct.normalized() *speed 
	move_and_slide()
			
func _try_pick_up(delta):
	for item in nearby_items:
		if item and item.is_inside_tree():
			my_items.append(item)
			print("You have taken: ", item)
			item.free_queue()
	nearby_items.clear()
			
func _pick_up(event): 
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_I:
			_try_pick_up(event) 
