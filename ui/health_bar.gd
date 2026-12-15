extends TextureRect

@onready var empty_heart: TextureRect = $EmptyHeart
@onready var full_heart: TextureRect = $FullHeart
const PLAYER_STATS = preload("uid://dklrnf7t2b4sy")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_empty_hearts(PLAYER_STATS.max_health)
	set_full_hearts(PLAYER_STATS.health)
	PLAYER_STATS.health_changed.connect(set_full_hearts)

func set_full_hearts(num: int) -> void:
	full_heart.size.x = num * 15

func set_empty_hearts(num: int) -> void:
	empty_heart.size.x = num * 15
	
