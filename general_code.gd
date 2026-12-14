extends Node

signal order_generated(order_data: Dictionary)
signal order_completed(reward: int, total_money: int)
signal order_failed(total_money: int)

const ORDER_TIME := 30.0
const REWARD := 10

# Pule po 4 elementy (możesz tu dać np. Stringi, ID lub Texture2D)
@export var arms_pool: Array[String] = ["res://sprite0009.png", "res://sprite0010.png", "res://sprite0011.png", "res://sprite0012.png"]
@export var legs_pool: Array[String] = ["res://sprite0014.png", "res://sprite0015.png", "res://sprite0016.png", "res://sprite0017.png"]
@export var face_pool: Array[String] = ["res://sprite0005.png", "res://sprite0006.png", "res://sprite0007.png", "res://sprite0008.png"]

# Podmień na własną ścieżkę lub zaktualizuj z zewnątrz przez update_player_monster()
var player_monster: Dictionary = {
	"arm": "",
	"leg": "",
	"eye": ""
}

var current_order: Dictionary = {}
var money: int = 0
var is_accepting_input: bool = false

@onready var timer: Timer = $OrderTimer
@onready var timer_label: Label = $HUD/TimerLabel
@onready var money_label: Label = $HUD/MoneyLabel
@onready var info_label: Label = $HUD/InfoLabel

func _ready() -> void:
	randomize()
	timer.wait_time = ORDER_TIME
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)
	_refresh_money_ui()
	start_next_order()

func _process(_delta: float) -> void:
	if timer.time_left > 0.0:
		timer_label.text = "%.1f s" % timer.time_left
	else:
		timer_label.text = "0.0 s"

func start_next_order() -> void:
	current_order = {
		"arm": arms_pool.pick_random(),
		"leg": legs_pool.pick_random(),
		"face": face_pool.pick_random()
	}
	is_accepting_input = true
	info_label.text = "New order!"
	order_generated.emit(current_order)
	timer.start(ORDER_TIME)

func update_player_monster(arm: String, leg: String, face: String) -> void:
	if not is_accepting_input:
		return
	
	player_monster["arm"] = arm
	player_monster["leg"] = leg
	player_monster["face"] = face
	
	if is_order_correct():
		_win_order()

func is_order_correct() -> bool:
	return (
		player_monster.get("arm", "") == current_order.get("arm", "")
		and player_monster.get("leg", "") == current_order.get("leg", "")
		and player_monster.get("face", "") == current_order.get("face", "")
	)

func _win_order() -> void:
	is_accepting_input = false
	timer.stop()
	money += REWARD
	_refresh_money_ui()
	info_label.text = "Done! +10$"
	order_completed.emit(REWARD, money)
	
	await get_tree().create_timer(30.0).timeout
	start_next_order()

func _on_timer_timeout() -> void:
	is_accepting_input = false
	info_label.text = "Time's up! +0$ — new order"
	order_failed.emit(money)
	
	await get_tree().create_timer(1.0).timeout
	start_next_order()

func _refresh_money_ui() -> void:
	if money_label:
		money_label.text = "%d $" % money
	else:
		push_warning("money_label is null")
