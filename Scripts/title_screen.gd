extends Control

const GAME_SCENE := "res://Scenes/level_1.tscn"

@onready var start_button: Button = $VBoxContainer/StartButton
@onready var quit_button: Button = $VBoxContainer/QuitButton

func _ready():
	start_button.pressed.connect(_on_start_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	start_button.grab_focus()

func _on_start_pressed():
	get_tree().change_scene_to_file(GAME_SCENE)

func _on_quit_pressed():
	get_tree().quit()
