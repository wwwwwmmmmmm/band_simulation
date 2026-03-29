extends Node

# 这是一个存放玩家所有数值的“大仓库”
# 可以在任何脚本里，通过 PlayerData.stats["health"] 来读取或修改它
var stats = {
	"health": 80,    # 生命值
	"stamina": 80,   # 体力值
	"mental": 80,    # 精神值
	"influence": 80  # 影响力
}

var is_dialogue_active = false
