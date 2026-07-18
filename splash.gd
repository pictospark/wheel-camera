extends Control

signal donebullshit
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	splash()
	
func splash():
	$us.show()
	$AnimationPlayer.play("fadein")
	$SplashSounds.playSound()
	await $SplashSounds.done
	donebullshit.emit()
	$AnimationPlayer.play("die")
	await $AnimationPlayer.animation_finished
	self.queue_free()
