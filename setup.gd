@tool
extends EditorScript

const REQUIRED_PLUGINS: Array[String] = [
	"godot-vim" # called vim-motion in AssetLib though
]

func _run() -> void:
	ProjectSettings.set("debug/gdscript/warnings/untyped_declaration", 2)		# sane types
	ProjectSettings.set("debug/gdscript/warnings/unsafe_property_access", 2)
	ProjectSettings.set("debug/gdscript/warnings/unsafe_call_argument", 2)
	ProjectSettings.set("display/window/stretch/mode", "canvas_items") 			# better scaling default
	ProjectSettings.set("editor/naming/script_name_casing", 2) 					# use snek case everywhere
	ProjectSettings.save()
	print("saved project settings")
	
	var all_plugins := get_all_plugins()
	for plugin in REQUIRED_PLUGINS:
		if all_plugins.find(plugin) == -1:
			print("please install ", plugin)
			continue
		elif not EditorInterface.is_plugin_enabled(plugin):
			EditorInterface.set_plugin_enabled(plugin, true)
			
func get_all_plugins() -> Array[String]:
	var dir := DirAccess.open("res://addons/")
	if not dir:
		return []

	var plugins: Array[String] = []	
	var folder_name := "."
	dir.list_dir_begin()
	while folder_name != "":
		folder_name = dir.get_next()
		if dir.current_is_dir() and folder_name != '.':
			plugins.append(folder_name)	
	return plugins
