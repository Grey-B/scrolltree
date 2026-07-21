class_name MainScene
extends Node

@onready var main_canvas: CanvasLayer = $MainCanvas
@onready var root_container: VBoxContainer = $MainCanvas/RootContainer


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("new_branch"):
		create_branch()


func create_branch() -> void:
	var branch: ScrollBranch = preload("uid://ci63ohdcs1sdl").instantiate()
	root_container.add_child(branch)
