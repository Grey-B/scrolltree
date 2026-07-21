class_name MainScene
extends Node

@onready var main_canvas: CanvasLayer = $MainCanvas
@onready var root_container: VBoxContainer = $MainCanvas/RootContainer

var branch: ScrollBranch = preload("uid://ci63ohdcs1sdl").instantiate()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("new_branch"):
		root_container.add_child(branch)
