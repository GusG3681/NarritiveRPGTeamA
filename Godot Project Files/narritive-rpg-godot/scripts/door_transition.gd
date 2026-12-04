extends Sprite2D

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var blocker = $StaticBody2D/CollisionShape2D

@export var locked = false

@export var topCoverImage = preload("res://art/Car2-Car3-Transition.png")
var topScaler = Vector2(1.0, 0.93)

var playerInArea = false
var holdingForAnimation = false
var open = false

#called when unlocking door to not close it until the player leaves
var holdDoorOpenAferUnlock = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("closed")
	$DoorTop.texture = topCoverImage
	$DoorTop.scale = topScaler
	if locked:
		lock()
	else:
		blocker.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not locked:
		if playerInArea and not holdingForAnimation and not open:
			_play_opening_animation()
		elif not playerInArea and not holdingForAnimation and open and not holdDoorOpenAferUnlock:
			_play_closing_animation()

func _on_area_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		playerInArea = true

func _play_opening_animation() -> void:
	open = true
	holdingForAnimation = true
	anim.play("opening")
	await anim.animation_finished
	holdingForAnimation = false

func _on_area_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		playerInArea = false
		holdDoorOpenAferUnlock = false

func _play_closing_animation() -> void:
	open = false
	holdingForAnimation = true
	anim.play("closing")
	await anim.animation_finished
	holdingForAnimation = false

func unlock() -> void:
	locked = false
	blocker.disabled = true
	holdDoorOpenAferUnlock = true
	while not open:
		while holdingForAnimation:
			await get_tree().process_frame
		if not open:
			await _play_opening_animation()

func lock() -> void:
	locked = true
	while open:
		while holdingForAnimation:
			await get_tree().process_frame
		if open:
			await _play_closing_animation()
	blocker.disabled = false
