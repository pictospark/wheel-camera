extends Control

@export var house:Node3D
@export var camera:Camera3D
@export var anim:AnimationPlayer
signal startGame

func _on_button_pressed() -> void:
	$AnimationPlayer.play("lefade")
	$Button.hide()
	anim.play("intro")
	$"../camerawheel".goaway()
	await anim.animation_finished
	house.open_window()
	startGame.emit()
	$"../camerawheel".show()
	camera.yeah = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	self.queue_free()


func _on_picto_pressed() -> void:
	OS.shell_open("https://pictospark.neocities.org")


func _on_toddlersoap_pressed() -> void:
	OS.shell_open("https://www.youtube.com/watch?v=Z1j7QlrSDlo")
