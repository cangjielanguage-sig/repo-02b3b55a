main() {
    addTwoNumber(3, 6) // 调用相加函数
}

// 相加函数，参数a和b分别为加数和被加数
func addTwoNumber(a : Int64, b : Int64) { 
    var res = a + b // 计算a和b的和，并赋值给res结果变量
    print("两数相加结果为:${res}\n") // 输出相加结果
} 
