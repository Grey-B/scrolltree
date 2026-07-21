class_name MainScene
extends Node

@onready var main_canvas: CanvasLayer = $MainCanvas
@onready var root_container: VBoxContainer = $MainCanvas/RootContainer

var base_branch: ScrollBranch = preload("uid://ci63ohdcs1sdl").instantiate()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("new_branch"):
		create_branch(base_branch)


func create_branch(branch: ScrollBranch) -> void:
	root_container.add_child(branch)
