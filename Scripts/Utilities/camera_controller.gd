extends Camera2D

var zoom_target : Vector2
@export var zoom_speed: float = 10
@export var pan_speed: float = 100
@export var drag_speed: float = 90
@export var zoom_scale: float = 0.1
@export var zoom_min: Vector2 = Vector2(0.5, 0.5)
@export var zoom_max: Vector2 = Vector2(4.5, 4.5)

var drag_start_mouse_position := Vector2.ZERO
var drag_start_camera_position := Vector2.ZERO
var is_dragging:= false
func _ready() -> void:
	zoom_target = zoom


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	perform_zoom(delta )
	simple_pan(delta)
	click_and_drag(delta)
	
func perform_zoom(delta: float) -> void:
	if Input.is_action_just_pressed("camera_zoom_in"):
		zoom_target *= (1+ zoom_scale)
		
	if Input.is_action_just_pressed("camera_zoom_out"):
		zoom_target *= (1- zoom_scale)
	
	zoom_target = clamp(zoom_target, zoom_min, zoom_max)
	zoom = zoom.slerp(zoom_target, zoom_speed * delta)
	
func simple_pan(delta: float) -> void:
	var move_amount = Vector2.ZERO
	if Input.is_action_pressed("camera_right"):
		move_amount.x += 1
	if Input.is_action_pressed("camera_left"):
		move_amount.x -= 1
	if Input.is_action_pressed("camera_up"):
		move_amount.y -= 1
	if Input.is_action_pressed("camera_down"):
		move_amount.y += 1
	
	move_amount = move_amount.normalized()
	position += move_amount * delta * pan_speed * sqrt(1/zoom.x) 
	
func click_and_drag(delta):
	if !is_dragging and Input.is_action_just_pressed("camera_pan"):
		drag_start_mouse_position = get_viewport().get_mouse_position()
		drag_start_camera_position = position
		is_dragging = true
		
	if is_dragging and Input.is_action_just_released("camera_pan"):
		is_dragging = false
		
	if is_dragging:
		var move_vector = get_viewport().get_mouse_position() - drag_start_mouse_position
		position = drag_start_camera_position - move_vector * delta * drag_speed * sqrt(1/zoom.x) 
		
