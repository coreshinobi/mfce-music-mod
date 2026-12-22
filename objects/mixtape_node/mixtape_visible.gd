extends Node2D

@export_category("Keep only on these mixtapes")
@export var main_mixtape: bool = true
@export var side_a: bool = false
@export var side_b: bool = false
@export var side_c: bool = false

@onready var bgm_tweak: int = SettingsManager.get_tweak("bgm_as_in_version", 0)

func _ready() -> void:
	match bgm_tweak:
		0: if !main_mixtape: remove()
		1: if !side_a: remove()
		2: if !side_b: remove()
		3: if !side_c: remove()

func remove():
	hide()
	queue_free()

#by laki
