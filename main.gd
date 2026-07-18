extends Node3D

#	i jus need some logic that isnt in the fucking camera script for the love of god

func _ready() -> void:
	$camerawheel.bird_name = "Nothing!"
	$camerawheel.bird_tag = "Experience comes with time."
	
func _on_area_3d_area_entered(area: Area3D) -> void:
	$camerawheel.bird_name = area.owner.bird_name
	$camerawheel.bird_tag = area.owner.bird_tag

func _on_area_3d_area_exited(area: Area3D) -> void:
	$camerawheel.bird_name = "Nothing!"
	$camerawheel.bird_tag = "Experience comes with time."


func _on_splash_donebullshit() -> void:
	$"Birds That I Hate".play()
