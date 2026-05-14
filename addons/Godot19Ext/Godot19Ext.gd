@tool
extends EditorPlugin


func _enter_tree() -> void:
	# var example := ExampleClass.new()
	# print(example.get_hello())
	print("hello!")
	pass

func _exit_tree() -> void:
	# a simple automation, which verifies that the plugin is loaded, when running on the CI with `--rider-addon-tests`
	var args = OS.get_cmdline_args()
	if "--addon-tests" in args:
		print("==== addon-tests finished ====")
