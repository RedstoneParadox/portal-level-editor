extends RefCounted
class_name VoxelData

var empty: bool = true
var type: VoxelType = VoxelType.OUTSIDE

var forward_texture: Texture2D = null
var forward_uv: Vector2 = Vector2.ZERO
var back_texture: Texture2D = null
var back_uv: Vector2 = Vector2.ZERO
var left_texture: Texture2D = null
var left_uv: Vector2 = Vector2.ZERO
var right_texture: Texture2D = null
var right_uv: Vector2 = Vector2.ZERO
var up_texture: Texture2D = null
var up_uv: Vector2 = Vector2.ZERO
var down_texture: Texture2D = null
var down_uv: Vector2 = Vector2.ZERO

func _init():
	pass

func set_inside():
	type = VoxelType.INSIDE
	
	clear_textures()

func set_outside():
	pass

func clear_textures():
	forward_texture = null
	forward_uv = Vector2.ZERO
	back_texture = null
	back_uv = Vector2.ZERO
	left_texture = null
	left_uv = Vector2.ZERO
	right_texture = null
	right_uv = Vector2.ZERO
	up_texture = null
	up_uv = Vector2.ZERO
	down_texture = null
	down_uv = Vector2.ZERO

	
func set_texture(normal: Vector3, texture: Texture2D, uv: Vector2):
	type = VoxelType.SURFACE
	
	match normal:
		Vector3.UP:
			up_texture = texture
			up_uv = uv
		Vector3.DOWN:
			down_texture = texture
			down_uv = uv
		Vector3.LEFT:
			left_texture = texture
			left_uv = uv
		Vector3.RIGHT:
			right_texture = texture
			right_uv = uv
		Vector3.FORWARD:
			forward_texture = texture
			forward_uv = uv
		Vector3.BACK:
			back_texture = texture
			back_uv = uv
		_:
			print("ERROR: passed non-normal vector as normal when setting voxel face texture.")
	
enum VoxelType {INSIDE, SURFACE, OUTSIDE}
		
