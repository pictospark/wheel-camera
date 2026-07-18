extends Camera3D

@onready var neck = $"../neck"
@onready var target = $"../neck/the_one_that_you_dont_look_out_of"
@export var sensitivity = 0.01
@onready var cam = $"../camerawheel"
@onready var birds = $"../birds".get_children()

var yeah = false
var zoomed_in = false


func _process(delta: float) -> void:
	if yeah:
		neck.rotation.y = clamp(neck.rotation.y, 0.8, 2.1)
		self.rotation.x = clamp(self.rotation.x, -0.6, 0.6)
		
		self.rotation.x = lerp(self.rotation.x, target.rotation.x, 0.05)
		self.rotation.y = lerp(self.rotation.y, neck.rotation.y, 0.05)
		self.fov = lerp(self.fov, target.fov, 0.05)
		
		if Input.is_action_just_pressed("zoomup"):
			zoom_in()
		if Input.is_action_just_pressed("zoomdown"):
			zoom_out()

func zoom_in():
	if not zoomed_in:
		target.fov = 13
		$"../Focus".play()
		cam.cmere()
		zoomed_in = true
func zoom_out():
	if zoomed_in:
		target.fov = 75
		$"../Focus".play()
		zoomed_in = false
		cam.goaway()

func _unhandled_input(event: InputEvent) -> void:
	if yeah:
		if event is InputEventMouseMotion:
			neck.rotate_y(-event.relative.x * sensitivity)
			target.rotate_z(event.relative.y * sensitivity)
	


func _on_camerawheel_photo_taken() -> void:
	pass


func _on_mainmenu_start_game() -> void:
	for i in birds:
		i.init_government_surveilance_drones()
