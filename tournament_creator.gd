extends Control

signal tournament_created(contestants)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_viewport().files_dropped.connect(_on_files_dropped)
	pass # Replace with function body.

# Thank you NetroScript
# https://github.com/NetroScript/SpeedCrop/blob/master/scripts/Application.gd#L264
func load_image(path) -> ImageTexture:
	var image = Image.new()
	var error = image.load(path)
	if error != OK:
		return null
	return ImageTexture.create_from_image(image)
func save_image(image: Image, path: String) -> int:
		
		# Get the extension of our image
		var extension := path.get_extension().to_lower()
		
		# Recursively ensure that the directory exists
		DirAccess.make_dir_recursive_absolute(path.get_base_dir())
		
		# Based on the extension call the different saving routines
		match extension:
			"png":
				return image.save_png(path)
			"jpg", "jpeg":
				return image.save_jpg(path, 0.8)
			"webp":
				return image.save_webp(path)
		
		return 0
var image_textures
@onready var v_box_container: VBoxContainer = $ScrollContainer/VBoxContainer
func _on_files_dropped(files):
	print("dropped:")
	image_textures = []
	for file in files:
		image_textures.append(load_image(file))
	for image_texture in image_textures:
		var text_rect = TextureRect.new()
		text_rect.texture = image_texture
		text_rect.expand_mode = TextureRect.EXPAND_FIT_HEIGHT_PROPORTIONAL
		v_box_container.add_child(text_rect)
	print(files)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

const TOURNAMENT = preload("uid://b45f7rkot4ad1")

func _on_generate_button_pressed() -> void:
	var contestants = {}
	var counter = 0
	for image_texture in image_textures:
		contestants[counter] = image_texture
		counter += 1
	tournament_created.emit(contestants)
