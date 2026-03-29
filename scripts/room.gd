extends Node2D

@onready var Dialogue_System = $Dialogue_System # 注意这里的名字要和你room场景树里的对上

# --- 🌟 剧本数据大升级：填入真实的 PNG 图片路径 🌟 ---
var my_story = [
	{
		"name": "小明", 
		"text": "嗯... 这里好像是我的卧室？", 
		"image": "res://pictures/main_role_picture.png" # 填入你的PNG路径
	},
	{
		"name": "小明", 
		"text": "哇！我终于有立绘了！不是小白块了！", 
		"image": "res://pictures/main_role_picture.png" # 换一张表情
	},
	{
		"name": "", 
		"text": "（演示结束）", 
		"image": "" # 如果这里留空，代码会显示默认立绘
	}
]

func _ready():
	# 依然是这行完美的调用
	Dialogue_System.start_dialogue(my_story)
