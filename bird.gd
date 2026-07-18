extends Node3D
class_name Bird

@onready var anim = $AnimationPlayer
@onready var sprite = $AnimatedSprite3D 
@onready var volume = $Area3D
@export var bird_name: String
@export var bird_tag: String
var birds = [
	"Blue Jay",
	"Northern Cardinal",
	"American Robin",
	"American Goldfinch",
	"American Crow"
]
@onready var birds_spriteframes = [
	load("res://assets/birds/bluejay.tres"),
	load("res://assets/birds/northern_cardinal.tres"),
	load("res://assets/birds/american_robin.tres"),
	load("res://assets/birds/american_goldfinch.tres"),
	load("res://assets/birds/american_crow.tres")
]
var birds_taglines = [
	"I could really use a wish right now.",
	"Very red!",
	"I thought they'd be brighter.",
	"Did you know finches are vegetarians?",
	"Caw!"
]

func set_random_bird():
	var a = randi_range(0,4)
	$AnimatedSprite3D.sprite_frames = birds_spriteframes[a]
	bird_name = birds[a]
	bird_tag = birds_taglines[a]

func init_government_surveilance_drones():
	set_random_bird()
	await get_tree().create_timer(randi_range(5,10)).timeout
	volume.monitorable = true
	anim.play("fly_in")
	sprite.play("fly")
	await get_tree().create_timer(randi_range(10,30)).timeout
	anim.play("fly_out")
	volume.monitorable = false
	await get_tree().create_timer(randi_range(10,30)).timeout
	init_government_surveilance_drones()
	
