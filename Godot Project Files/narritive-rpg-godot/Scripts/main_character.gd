extends CharacterBody2D

@export var SPEED = 1000

#tracks which way sprite is facing
var flip = 1
var flipMode = 0

var can_move = true

var playingMoveAnimation = false

var standScale = Vector2(0.18, 0.18)
var walkScale = Vector2(0.26, 0.26)

func stop_walking() -> void:
	if not playingMoveAnimation:
		$AnimatedSprite2D.play("Stand")
		$AnimatedSprite2D.scale = standScale

func move_to(x) -> void:
	playingMoveAnimation = true
	$AnimatedSprite2D.play("Walk")
	$AnimatedSprite2D.scale = walkScale
	#flips to walk back
	if flip == 1:
		flip = 0
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	while position.x > x:
		velocity.x = -SPEED
		await get_tree().create_timer(0.0).timeout
	velocity = Vector2(0, 0)
	#flips to face npc
	if flip == 0:
		flip = 1
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	playingMoveAnimation = false
	stop_walking()

func walk_off_right() -> void:
	playingMoveAnimation = true
	$AnimatedSprite2D.play("Walk")
	$AnimatedSprite2D.scale = walkScale
	#turns right
	if flip == 0:
		flip = 1
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	while position.x < 9000:
		velocity.x = -SPEED
		await get_tree().create_timer(0.0).timeout
	velocity = Vector2(0, 0)
	playingMoveAnimation = false
	stop_walking()

func _physics_process(delta: float) -> void:
	
	if playingMoveAnimation or not can_move:
		move_and_slide()
		return
	
	velocity = Vector2(0, 0)
	
	if Input.is_action_pressed("Left"):
		velocity.x -= 1
	if Input.is_action_pressed("Right"):
		velocity.x += 1
	if Input.is_action_pressed("Back"):
		velocity.y -= 1
	if Input.is_action_pressed("Forward"):
		velocity.y += 1
	velocity = velocity.normalized() * SPEED
	if velocity.x > 0 and flip == 0:
		flip = 1
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	if velocity.x < 0 and flip == 1:
		flip = 0
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	
	
	#if flipMode == 0 and $AnimatedSprite2D.animation == "Walk":
			#flipMode == 1
			#$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	#elif flipMode == 1 and $AnimatedSprite2D.animation == "Stand":
			#flipMode == 0
			#$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
	
	if velocity.length() == 0:
		$AnimatedSprite2D.play("Stand")
		$AnimatedSprite2D.scale = standScale
	else:
		$AnimatedSprite2D.play("Walk")
		$AnimatedSprite2D.scale = walkScale
	move_and_slide()
	velocity = Vector2(0, 0)
