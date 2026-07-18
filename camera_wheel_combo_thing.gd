extends Control

@export var cam_input:Camera3D

@onready var spinnyspin = $circle/spinnyspin
@onready var selector = $circle/selector
@onready var lens = $circle/mainfilters.material
@onready var lensfocus = $circle/focus.material
@onready var covers = [get_node("circle/covers/cover1"),get_node("circle/covers/cover2"),get_node("circle/covers/cover3"),get_node("circle/covers/cover4")]
@onready var photoout = $overlay/photobg/photoOutput
var remaining_values = 4
var can_input = false
var viewing_photo = false
signal photo_taken
# top,right,bottom,left
var slice_values = []
var current_selected_position = 0
var cant_select = []
var lens_filters = ["LALALALA","shader_parameter/brightness", "shader_parameter/contrast", "shader_parameter/saturation"]

@export var bird_name : String
@export var bird_tag : String

func reset():
	can_input = true
	$AnimationPlayer.play("RESET")
	remaining_values = 4
	slice_values = []
	cant_select = []
	
#	w for loops
	for i in covers:
		i.hide()
	for i in lens_filters:
		lens.set(i,1)
	lensfocus.set("shader_parameter/focus", 1)
	var values = [0,90,180,270]
	for i in spinnyspin.get_children():
		var val_pick = values.pick_random()
		values.erase(val_pick)
		i.rotation_degrees = (val_pick)
		slice_values.append(val_pick/90 + 1)
		
func _process(delta: float) -> void:
	if not viewing_photo:
		$overlay/BirdName.text = bird_name
		$overlay/BirdTagline.text = bird_tag
	if can_input:
		if Input.is_action_just_pressed("ui_left"):
			selector.rotation_degrees = 270
			current_selected_position = 3
			$Beep.play()
		elif Input.is_action_just_pressed("ui_right"):
			selector.rotation_degrees = 90
			current_selected_position = 1
			$Beep.play()
		elif Input.is_action_just_pressed("ui_up"):
			selector.rotation_degrees = 0
			current_selected_position = 0
			$Beep.play()
		elif Input.is_action_just_pressed("ui_down"):
			selector.rotation_degrees = 180
			current_selected_position = 2
			$Beep.play()
		elif Input.is_action_just_pressed("ui_select"):
			select(current_selected_position)
			$Beep.play()
		elif Input.is_action_just_pressed("ui_accept"):
			continuer()

func select(pos:int):
	if pos not in cant_select:
		print("current pos: ", pos)
		print("pos val: ", slice_values[pos])
		covers[pos].show()
		remaining_values -= 1
		cant_select.append(pos)
		if pos == 0:
			lensfocus.set("shader_parameter/focus", 1+ (slice_values[pos] / 2))
		else:
			lens.set(lens_filters[pos], 1+ (slice_values[pos] / 2))
		await get_tree().create_timer(0.5).timeout
		rotate()

func rotate():
	$Focus.play()
	can_input = false
	
#	actually rotate
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(spinnyspin, "rotation_degrees", spinnyspin.rotation_degrees+90, 0.2)
	await tween.finished
	tween.kill()
#	shift values
	shift(slice_values, true)
	print(slice_values)
	if remaining_values == 0:
		photo()
	else:
		can_input = true
	
#god im making a new function for this i cant be fucked
func shift(a:Array, forwards:bool):
	if forwards:
		a.insert(0,a.pop_back())
	else:
		a.insert(3,a.pop_front())
	return a

func photo():
	$AnimationPlayer.play("wheelfade")
	await get_tree().create_timer(1.2).timeout
	$Shutter.play()
	await get_tree().create_timer(0.4).timeout
	photo_taken.emit()
	$circle.hide()
	$Lens.hide()
	$fullfilters.show()
	await RenderingServer.frame_post_draw
	photoout.texture = ImageTexture.create_from_image(get_viewport().get_texture().get_image())
	viewing_photo = true
	await RenderingServer.frame_post_draw
	$fullfilters.hide()
	$circle.show()
	$Lens.show()
	$overlay.show()
	self.propagate_call("set_mouse_filter", [Control.MOUSE_FILTER_STOP])
	reset()

func cmere():
	$AnimationPlayer.play("fadein")
	can_input = true

func goaway():
	$AnimationPlayer.play("fadeout")
	can_input = false

func _ready() -> void:
	self.propagate_call("set_mouse_filter", [Control.MOUSE_FILTER_IGNORE])
	reset()
	

func continuer() -> void:
	self.propagate_call("set_mouse_filter", [Control.MOUSE_FILTER_IGNORE])
	$overlay.hide()
	viewing_photo = false
