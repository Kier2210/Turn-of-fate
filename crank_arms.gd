extends Node2D

signal progress_changed(progress: float)
signal cranked(delta_angle: float)
signal spin_completed(spin_count: int)
signal crank_completed

@export var rotations_required: float = 4.0
@export var allow_reverse: bool = true
@export var stage_textures: Array[Texture2D] = []

@onready var handle_area: Area2D = $HandleArea
@onready var sprite: Sprite2D = $Sprite2D
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

var is_dragging: bool = false
var previous_angle: float = 0.0
var total_angle: float = 0.0
var max_angle: float = 0.0
var current_stage: int = 0

func _ready() -> void:
	max_angle = rotations_required * TAU
	handle_area.input_event.connect(_on_handle_input_event)
	_update_visuals(0)

func _on_handle_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		is_dragging = true
		previous_angle = get_mouse_angle()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		is_dragging = false

func _process(_delta: float) -> void:
	if not is_dragging:
		return

	var current_angle := get_mouse_angle()
	var delta_angle := angle_difference(previous_angle, current_angle)

	if not allow_reverse and delta_angle < 0.0:
		delta_angle = 0.0

	var new_total := clampf(total_angle + delta_angle, 0.0, max_angle)
	var actual_delta := new_total - total_angle

	if actual_delta != 0.0:
		total_angle = new_total
		rotation += actual_delta
		cranked.emit(actual_delta)
		_check_full_spin()

		var progress := total_angle / max_angle
		progress_changed.emit(progress)
		if is_equal_approx(progress, 1.0):
			crank_completed.emit()

	previous_angle = current_angle

func _check_full_spin() -> void:
	var completed_spins := int(floor(total_angle / TAU))
	if completed_spins != current_stage:
		current_stage = completed_spins
		_update_visuals(current_stage)
		spin_completed.emit(current_stage)

func _update_visuals(stage: int) -> void:
	if stage_textures.size() > 0 and is_instance_valid(sprite):
		var clamped_stage := clampi(stage, 0, stage_textures.size() - 1)
		sprite.texture = stage_textures[clamped_stage]
		
	if is_instance_valid(anim_sprite):
		anim_sprite.frame = stage

func get_mouse_angle() -> float:
	return (get_global_mouse_position() - global_position).angle()
	
	
