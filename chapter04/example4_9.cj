// 计算圆的面积
func circleArea(redius : Float64) {
    redius * redius * 3.1415926
}

main() {
    let redius = 3.0 // 圆半径
    let area = circleArea(redius) // 计算圆的面积
    println("半径为${redius}的圆面积为${area}")
}
