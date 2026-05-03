extends Area2D

@export var speed = 400 # how fast the palyer will move (pixels/sec)
var screen_size # size of the game screen
@onready var player: AnimatedSprite2D = $AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size # pulls the x and y dimensions of the viewport
	print(screen_size)


# Called every frame. 'delta' is the elapsed time since the previous frame.sasdew
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO # the player's movement vector
	if Input.is_action_pressed("move_up"):
		velocity.y += -1
	elif Input.is_action_pressed("move_down"):
		velocity.y += 1
	elif Input.is_action_pressed("move_left"):
		velocity.x += -1
	elif Input.is_action_pressed("move_right"):
		velocity.x += 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		player.play()
	else:
		player.stop()
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		player.animation = "left"
		player.flip_v = false
		player.flip_h = velocity.x > 0
	elif velocity.y != 0:
		player.animation="up"
		player.flip_v = velocity.y > 0	
