extends CanvasLayer

# 获取节点的引用
@onready var avatar_button = $AvatarButton
@onready var stats_panel = $StatsPanel

# 获取四个进度条的引用
@onready var bar_health = $StatsPanel/VBoxContainer/Row1/BarHealth
@onready var bar_stamina = $StatsPanel/VBoxContainer/Row2/BarStamina
@onready var bar_mental = $StatsPanel/VBoxContainer/Row3/BarMental
@onready var bar_influence = $StatsPanel/VBoxContainer/Row4/BarInfluence

func _ready():
	stats_panel.hide() # 一开始隐藏状态栏
	update_stats_display() # 游戏一开始就读取一次数值

# 刷新显示的函数
func update_stats_display():
	# 直接调用了 PlayerData (那个独立文件) 里的数据！
	bar_health.value = PlayerData.stats["health"]
	bar_stamina.value = PlayerData.stats["stamina"]
	bar_mental.value = PlayerData.stats["mental"]
	bar_influence.value = PlayerData.stats["influence"]

# 当鼠标进入头像区域
func _on_avatar_button_mouse_entered():
	if PlayerData.is_dialogue_active == true:
		return
		
	update_stats_display() # 每次看的时候都刷新一下最新数据
	stats_panel.show()

# 当鼠标离开头像区域
func _on_avatar_button_mouse_exited():
	stats_panel.hide()
