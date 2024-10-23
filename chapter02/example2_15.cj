/*
    计算成年男性的体制率(BFR)
    董昱 2021年9月28日
*/
main(){
    // 输入: 成年男性的腰围(cm)
    var waistline = 94.0
    // 输入: 成年男性的体重(kg)
    var weight = 85.0
    // 计算参数a
    var a : Float64 = waistline * 0.74
    // 计算参数b
    var b : Float64 = weight * 0.082 + 44.74
    // 计算体脂肪重量(kg)
    var fatweight: Float64 = a - b
    print("体脂肪重量: ${fatweight}kg\n")
    // 计算体脂率
    var bfr : Float64 = fatweight / weight
    print("体脂率(BFR): ${Int8(bfr*100.0)}%\n")
}
