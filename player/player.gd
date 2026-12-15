class_name Player extends CharacterBody2D

const SPEED = 100.0
const ROLL_SPEED = 125.0

@export var stats:Stats

var input_vector := Vector2.ZERO
var last_input_vector := Vector2(0 ,1)

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var playback = animation_tree.get("parameters/StateMachine/playback") as AnimationNodeStateMachinePlayback
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var blink_animation_player: AnimationPlayer = $BlinkAnimationPlayer

func _ready() -> void:
	hurtbox.hurt.connect(take_hit.call_deferred)
	stats.no_health.connect(die.call_deferred)
	
func _physics_process(_delta: float) -> void:
	var state = playback.get_current_node()
	match state:
		"MoveState": handle_move()
		"AttackState": pass
		"RollState": handle_roll()
			
	
func die():
	hide()
	remove_from_group("player")
	process_mode = Node.PROCESS_MODE_DISABLED

func handle_move():
	input_vector = Input.get_vector("move_left","move_right","move_up","move_down")
			
	if input_vector != Vector2.ZERO:
		last_input_vector = input_vector
		update_blend_positions()
	
	if Input.is_action_just_pressed("attack"):
		playback.travel("AttackState")
	
	if Input.is_action_just_pressed("roll"):
		playback.travel("RollState")

	velocity = input_vector * SPEED
	move_and_slide()

func handle_roll():
	velocity = last_input_vector.normalized() * ROLL_SPEED
	move_and_slide()

func take_hit(other_hitbox: Hitbox):
	stats.health -= other_hitbox.damage
	blink_animation_player.play("blink")

func update_blend_positions():
	animation_tree.set("parameters/StateMachine/MoveState/RunState/blend_position", input_vector)
	animation_tree.set("parameters/StateMachine/MoveState/StandState/blend_position", input_vector)
	animation_tree.set("parameters/StateMachine/AttackState/blend_position", input_vector)
	animation_tree.set("parameters/StateMachine/RollState/blend_position", input_vector)
