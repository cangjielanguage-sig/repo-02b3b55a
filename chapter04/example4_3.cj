main() { // 主函数
	getReady() // 准备动作
	run() // 跑步
	rest() // 休息
}

func getReady() { // 
	getJointReady() // 关节运动
	getMuscleReady() // 肌肉预热
} 

func getJointReady() { // 关节运动
	print("关节运动!\n")
} 

func getMuscleReady() { // 肌肉预热
	print("肌肉预热!\n")
} 

func run() { // 跑步
	print("跑步!\n")
} 

func rest() { // 休息
	breathEvenly() // 调整呼吸
	stretchLegs() // 拉伸动作
} 

func breathEvenly() { // 调整呼吸
	print("调整呼吸!\n")
} 

func stretchLegs() { // 拉伸动作
	print("拉伸动作!\n")
} 
