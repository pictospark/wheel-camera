extends Node

signal done

func playSound():
	var sound = self.get_children()[randi_range(0,3)]
	sound.play()
	await sound.finished
	done.emit()
