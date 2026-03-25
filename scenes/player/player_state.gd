extends State
class_name PlayerState

class States:
	const IDLE = "Idle"
	const WALKING = "Walking"
	const RUNNING = "Running"
	const JUMPING = "Jumping"
	const FALLING = "Falling"
	
@onready var player: Player = owner as Player
	
func _ready() -> void:
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a Player node.")
	await player.ready


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
