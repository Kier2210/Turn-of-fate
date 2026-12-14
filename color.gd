extends Sprite2D

@export var stage_textures: Array[Texture2D] = []


func _on_crank_spin_completed(spin_count: int) -> void:
	if stage_textures.size() > 0:
		var index := clampi(spin_count, 0, stage_textures.size() - 1)
		texture = stage_textures[index]


func _on_crank_2_spin_completed(spin_count: int) -> void:
	if stage_textures.size() > 0:
		var index := clampi(spin_count, 0, stage_textures.size() - 1)
		texture = stage_textures[index]


func _on_crank_3_spin_completed(spin_count: int) -> void:
	if stage_textures.size() > 0:
		var index := clampi(spin_count, 0, stage_textures.size() - 1)
		texture = stage_textures[index]


func _on_crank_4_spin_completed(spin_count: int) -> void:
	if stage_textures.size() > 0:
		var index := clampi(spin_count, 0, stage_textures.size() - 1)
		texture = stage_textures[index]
