extends Control

@export var house:Node3D
@export var camera:Camera3D
@export var anim:AnimationPlayer
signal startGame
var ingame = false

func _on_button_pressed() -> void:
	$main/AnimationPlayer.play("lefade")
	anim.play("intro")
	$"../camerawheel".goaway()
	await anim.animation_finished
	ingame = true
	house.open_window()
	startGame.emit()
	$"../camerawheel".show()
	camera.yeah = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	$main.hide()
	$main/AnimationPlayer.play("RESET")
	

func _on_options_pressed() -> void:
	$main.hide()
	$options.show()


func _on_takemebackbro_pressed() -> void:
	$options.hide()
	
	if not ingame:
		$main.show()

func _on_quit_pressed() -> void:
	get_tree().quit()
