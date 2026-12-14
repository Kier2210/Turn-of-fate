extends Control


func _ready() -> void:
	# Connect the button's pressed signal to the function below.
	$StartButton.pressed.connect(_on_start_button_pressed)


func _on_start_button_pressed() -> void:
	# Change to the next scene.
	get_tree().change_scene_to_file("res://main_scene.tscn")


