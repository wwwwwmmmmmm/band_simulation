extends Control

# --- 定义外部可以随时替换的立绘资源 ---
@export var default_sprite: Texture2D # 比如默认立绘

# --- 获取子节点引用 ---
@onready var character_sprite = $CharacterSprite
@onready var name_label = $NameLabel
@onready var content_label = $ContentLabel

# --- 内部逻辑变量  ---
var current_story_list = [] # 用于存放当前这一大段对话数据
var current_line_index = 0  # 当前播到第几句
var is_typing = false       # 是否正在打字
var current_tween: Tween    # 打字机动画小精灵

# ==========================================
# 定义两个外部可调用的接口函数
# ==========================================

# 接口1：其他场景只需要调用这个函数，传入一段故事数据，就可以开始对话
# data 的格式必须是：[{"name":"人名", "text":"话", "image":"立绘图片路径"}]
func start_dialogue(story_data: Array):
	if story_data.is_empty():
		hide() # 没数据就隐藏自己
		return
	
	current_story_list = story_data
	current_line_index = 0
	
	PlayerData.is_dialogue_active = true
	show() # 显示自己
	# 开始播放第一句
	show_current_line()

# 接口2：这个用来停止打字机，让文字直接显示完整
func force_show_all_text():
	if is_typing and current_tween.is_running():
		current_tween.kill() # 掐死动画
		content_label.visible_ratio = 1.0 # 直接拉满
		is_typing = false

# ==========================================
# 打字机
# ==========================================

# 显示当前这一句对话
func show_current_line():
	# 获取数据
	var data = current_story_list[current_line_index]
	
	# 设置名字
	name_label.text = data.get("name", "")
	
	# 设置内容
	var content = data.get("text", "")
	content_label.text = content
	
	# 设置立绘
	var sprite_path = data.get("image", "") # 获取数据里的图片路径
	if sprite_path == "":
		# 如果没有指定立绘，我们用编辑器设定的默认立绘占位
		character_sprite.texture = default_sprite
		# 或者干脆隐藏立绘：character_sprite.hide()
	else:
		# 加载这个图片并设置它
		character_sprite.texture = load(sprite_path)
		character_sprite.show()

	# --- 启动打字机动画 ---
	content_label.visible_ratio = 0.0 # 瞬间藏起来
	is_typing = true
	#next_button.text = "瞬间跳完" # (可选) 

	# 召唤动画精灵
	if current_tween:
		current_tween.kill() # 防止之前的动画还在跑
	current_tween = create_tween()
	# 把进度拉满需要的时间，这里为了演示加快点
	current_tween.tween_property(content_label, "visible_ratio", 1.0, 1.0) 
	
	await current_tween.finished
	is_typing = false

func advance_dialogue():
	if is_typing:
		force_show_all_text()
	else:
		current_line_index += 1
		if current_line_index < current_story_list.size():
			show_current_line()
		else:
			#对话全播完了，通知全局解除封印
			PlayerData.is_dialogue_active = false 
			hide() 

# ==========================================
# 接管所有按键和鼠标
# ==========================================
func _input(event):
	# 如果当前对话框是隐藏的 直接退出
	if visible == false:
		return
	
	# 判断 1：按下了鼠标左键？
	var is_mouse_click = event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed
	
	# 判断 2：按下了空格键或回车键？
	var is_space_pressed = event.is_action_pressed("ui_accept")
	
	# 如果满足其中任何一个条件
	if is_mouse_click or is_space_pressed:
		advance_dialogue() # 调用推进对话的逻辑！
