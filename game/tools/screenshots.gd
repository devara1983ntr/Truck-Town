extends Node
## Renders reference screenshots into res://.shots. Needs a display (or xvfb-run):
##   godot --rendering-method gl_compatibility --resolution 1600x720 res://tools/screenshots.tscn
const Menu := preload("res://car_select/car_select.tscn")
var app: Control


func wait(n: int) -> void:
	for i in n:
		await get_tree().process_frame


func shot(name: String) -> void:
	await wait(3)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("res://.shots/%s.png" % name)
	print("shot ", name)


func _ready() -> void:
	DirAccess.make_dir_absolute("res://.shots")
	FileAccess.open("res://.shots/.gdignore", FileAccess.WRITE)
	Game.save_path = "user://shot_save.json"
	Game.settings = Game.DEFAULTS.duplicate()
	Game.settings.tutorial_seen = true
	app = Menu.instantiate()
	add_child(app)
	await shot("01_main")
	app.open("play")
	await shot("02_play")
	app.open("controls")
	await shot("03_controls")
	app._stack.clear()
	app.open("main", false)
	app.selected_job = "loop"
	await app.start_game(0)
	await wait(12)
	await shot("04_drive_day")
	app.hud.show_pause()
	await shot("05_pause")
	app.to_menu()
	app.selected_job = ""
	Game.set_setting("last_mood", 3)
	await app.start_game(1)
	await wait(12)
	await shot("06_trailer_night")
	app.to_menu()
	Game.set_setting("last_mood", 2)
	await app.start_game(2)
	await wait(20)
	await shot("07_tow_sunset")
	DirAccess.remove_absolute(Game.save_path)
	get_tree().quit()
