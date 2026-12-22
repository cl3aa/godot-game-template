extends GutTest


func test_template_project_has_a_main_scene() -> void:
	assert_eq(ProjectSettings.get_setting("application/config/name"), "Godot Game Template")
	assert_eq(ProjectSettings.get_setting("application/run/main_scene"), "res://scenes/main.tscn")
	assert_true(FileAccess.file_exists("res://scenes/main.tscn"))
